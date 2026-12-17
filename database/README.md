# MySQL development database

Development connection: `127.0.0.1:3307`, database `uitm_green_campus`.
Verified with Laragon MySQL 8.0.30 on 17 December 2026.

## Schema

- `uitm_green_campus.sql`: initial MySQL schema, including database creation.
- `uitm_green_campus.dbml`: matching diagram source for dbdiagram.io.
- `volunteers`: six registration fields, unique student ID/email, automatic `registered_at` and a timestamp index.
- `admins`: unique username, case-sensitive password hash storage, active flag and automatic `created_at`.

Both tables use InnoDB and UTF-8. No foreign key is needed: registration is independent of administrators. Uniqueness assumes one registration per student for this single event. The schema contains no seeded volunteers or fixed administrator credentials. On this development machine, an `admin` account has been provisioned with a generated password in ignored `tmp/admin-credentials.json`.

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

Set these in the shell that starts Tomcat. An already-running server does not inherit later environment changes. No `.env` file is loaded. Keep actual credentials out of source files.

Maven packages MySQL Connector/J, the connection helper and configuration into the WAR. Development now serves the built application under `target/uitm-green-campus`, including compiled Java classes and dependency JARs. Stop the previous development server, then run:

```powershell
./scripts/Start-Dev.ps1
```

The script builds the application, configures an isolated Tomcat base under `target/dev-tomcat`, and serves `http://localhost:8080/uitm-green-campus/`. Rebuild and restart after source changes. Do not run `mvn clean` while this server is running. Java 17+ and Tomcat 10.1 are required.

Connections set the MySQL session timezone to UTC. The dashboard renders timestamps using `Asia/Kuala_Lumpur`. DAOs close each connection, statement and result set with try-with-resources.

## Administrator provisioning

The local login is `http://localhost:8080/uitm-green-campus/login`. Public navigation intentionally has no admin link. The local username/password are in `tmp/admin-credentials.json`, excluded from Git; never include this file in the submission ZIP.

For a fresh database, build first and run this command in an interactive terminal with the database environment variables set:

```powershell
java -cp 'target/classes;target/uitm-green-campus/WEB-INF/lib/*' my.edu.uitm.greencampus.tools.CreateAdmin
```

Enter a username and a password of at least 12 characters (at most 72 UTF-8 bytes). The tool stores a salted bcrypt hash at cost 12. It also accepts `ADMIN_USERNAME`/`ADMIN_PASSWORD` environment variables for noninteractive provisioning; remove the password variable afterward. Existing usernames are never overwritten. Do not place a password on the command line.

## Verification

After importing the schema and setting credentials:

```powershell
$env:DB_INTEGRATION_TEST = 'true'
mvn package
Remove-Item Env:DB_INTEGRATION_TEST
```

Six schema integration tests exercise real JDBC inserts and reads, Unicode/apostrophes and leading-zero IDs, generated timestamps, UTC session time, unique student IDs/emails/usernames, NULL rejection, invalid shirt sizes and admin defaults. Each test rolls back its rows. MySQL auto-increment values may still advance after rollback. These tests are skipped unless `DB_INTEGRATION_TEST=true`; normal builds require no live database.

With Tomcat running, also set `$env:APP_INTEGRATION_TEST = 'true'` and run `mvn test`. The two live HTTP tests create uniquely named test admins/registrations, verify CSRF, duplicate handling, database persistence, session rotation, deactivation and logout, then delete only their own rows. `APP_BASE_URL` optionally overrides the local application URL. Eight unit tests plus six schema tests and two HTTP tests pass (16 total).

Browser verification lives in `tests/browser-flow.cjs`. Provide `TEST_ADMIN_USERNAME`, `TEST_ADMIN_PASSWORD`, `DB_USER`, and access to Playwright (`PLAYWRIGHT_MODULE` optionally points to its installed module). `CHROME_PATH` and `SCREENSHOT_DIR` are optional. Run `node tests/browser-flow.cjs`. It exercises real registration and DataTables with 13 synthetic volunteers, then removes only those test rows using the MySQL CLI. Existing contact-format regressions run with `node --test --test-isolation=none tests/contact-validation.test.cjs`.

After verification, the database contains no test volunteers and retains only the provisioned development admin.

An isolated Tomcat instance pointing to an unreachable database also verified safe HTTP 503 feedback for registration/login; the normal MySQL service was left running.

## Connected application

`POST /register` validates all six fields and CSRF, saves via a JDBC PreparedStatement, and reports success only after the insert succeeds. Duplicate registrations return 409. `/login` verifies the stored bcrypt hash and active flag, rotates the session ID, and redirects to `/admin/dashboard`. An authentication filter protects all `/admin/*` routes and rechecks active status. `/logout` accepts a CSRF-protected POST and invalidates the session. Idle sessions expire after 30 minutes. Login attempts are limited per client IP (10 per 15 minutes, reset on successful login; in-memory, single-instance).

The dashboard escapes database values and provides local jQuery DataTables search, multi-column sorting, pagination and program/T-shirt filters. Database failures produce generic feedback, never SQL or credentials. HTTP contract: `docs/http-contract.md`. The demo event date remains labelled as such; final submission/video preparation is separate.
