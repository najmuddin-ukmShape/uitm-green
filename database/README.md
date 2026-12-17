# MySQL development database

Development connection: `127.0.0.1:3307`, database `uitm_green_campus`.
Verified with Laragon MySQL 8.0.30 on 17 December 2026.

## Schema

- `uitm_green_campus.sql`: initial MySQL schema, including database creation.
- `uitm_green_campus.dbml`: matching diagram source for dbdiagram.io.
- `volunteers`: six registration fields, unique student ID/email, automatic `registered_at` and a timestamp index.
- `admins`: unique username, case-sensitive password hash storage, active flag and automatic `created_at`.

Both tables use InnoDB and UTF-8. No foreign key is needed: registration is independent of administrators. Uniqueness assumes one registration per student for this single event. There are no seeded volunteers or default administrator credentials.

## Initial import

From the project root in PowerShell:

```powershell
mysql --protocol=TCP --host=127.0.0.1 --port=3307 --user=root -p --default-character-set=utf8mb4 --execute="source database/uitm_green_campus.sql"
```

Enter your local MySQL password at the prompt; press Enter if the local account has no password. The current development server accepted the local root account with an empty password. Use a dedicated database account for deployment.

The initial import has already been applied on this development machine. It is for a fresh database: rerunning it reports existing tables rather than replacing them. Future schema changes need explicit migrations; this file never drops tables or deletes records.

## Java configuration

`src/main/resources/database.properties` supplies host, port `3307` and database defaults. `DatabaseConnection.getConnection()` reads these plus optional environment overrides:

| Variable | Default |
| --- | --- |
| `DB_HOST` | `127.0.0.1` |
| `DB_PORT` | `3307` |
| `DB_NAME` | `uitm_green_campus` |
| `DB_USER` | Required |
| `DB_PASSWORD` | Empty password if unset |

For the current local development account:

```powershell
$env:DB_USER = 'root'
$env:DB_PORT = '3307'
$env:DB_PASSWORD = ''
```

Set these in the shell that starts Tomcat. An already-running server does not inherit later environment changes; restart it from the configured shell when connecting the backend. No `.env` file is loaded. Keep actual credentials out of source files.

Maven packages MySQL Connector/J, the connection helper and configuration into the WAR. Deploy the built WAR for Java backend work; the current source-only JSP preview does not automatically receive compiled Java classes or dependency JARs.

Connections set the MySQL session timezone to UTC. Render timestamps using `Asia/Kuala_Lumpur` in the eventual dashboard. Callers must close each connection, statement and result set with try-with-resources.

## Verification

After importing the schema and setting credentials:

```powershell
$env:DB_INTEGRATION_TEST = 'true'
mvn package
Remove-Item Env:DB_INTEGRATION_TEST
```

Six integration tests exercise real JDBC inserts and reads, Unicode/apostrophes and leading-zero IDs, generated timestamps, UTC session time, unique student IDs/emails/usernames, NULL rejection, invalid shirt sizes and admin defaults. Each test rolls back its rows. MySQL auto-increment values may still advance after rollback. Tests are skipped unless `DB_INTEGRATION_TEST=true`; normal builds require no live database.

Verification passed against port 3307; both tables contain zero rows after tests.

## Remaining application work

The registration Servlet/DAO, server-side validation, password hashing and initial admin provisioning, login/session handling and dashboard are not implemented yet. `NOT NULL` does not reject empty strings or malformed emails. Validate every field in the Servlet and retain MySQL strict mode for enum/length enforcement. Generate Argon2id or bcrypt hashes in Java before inserting administrator accounts.
