# UiTM Green Campus Initiative: Tree Planting Volunteer Program

**CSC584 — Individual Assignment #1**  
**Semester:** September 2026 – February 2027  
**Organizer:** Faculty of Computer and Mathematical Sciences (FSKM), UiTM Shah Alam  
**Event venue:** Amphitheatre, UiTM Shah Alam  
**Submission:** Week 14, via UiTM UFUTURE (exact date to be confirmed)

> **Project status (17 December 2026):** Five public JSP pages share navigation, footer and a working volunteer registration form. Registration saves to MySQL on port **3307** with server validation and automatic timestamps. Database-backed admin login, session protection, DataTables dashboard and logout are connected. Home uses a labelled demo schedule; gallery identification and real-photo hero placement notes remain in the requirements audit. See [database setup and admin access](database/README.md), [HTTP contract](docs/http-contract.md), [implementation notes](docs/landing-page.md) and [requirements audit](docs/requirements-audit.md). Video walkthrough and submission ZIP remain pending.

## 1. Project overview

This project is a **dynamic Java web application** for the *UiTM Green Campus Initiative: Tree Planting Volunteer Program*. It aims to:

- Introduce the tree-planting event and environmental awareness themes to students.
- Explain the connection between tree planting and Sustainable Development Goals (SDGs).
- Allow UiTM students to register as volunteers online.
- Store volunteer registrations in a relational database.
- Allow authorized FSKM organizers to log in securely and review volunteer registrations using a searchable, sortable and paginated dashboard.

This is a **JSP/Servlet project**, not a Laravel, PHP, React or Spring Boot application. Maven is the chosen build tool; it is **recommended for this project, not explicitly required by the lecturer**.

### Intended user roles

| Role | Main responsibilities |
| --- | --- |
| Visitor / student | Browse event information, SDGs, gallery, guidelines and developer profile. |
| Volunteer / student | Complete and submit the registration form. |
| FSKM administrator | Log in, access the protected dashboard, view and filter registered volunteers, and log out. |

## 2. Required assignment features

### 2.1 Public website — five informational pages

**Every page must have consistent top navigation and a footer.** The registration form can be a separate page opened from the Home page.

| Page | Required content |
| --- | --- |
| **Home** | Actual photo of the UiTM Shah Alam Amphitheatre; event title, date, time and venue; **Register as Volunteer** button; event overview explaining venue selection; Google Maps button that opens in a new tab (`target="_blank"`). |
| **SDG & Awareness** | Exactly **2 SDG cards**: SDG 15 (Life on Land) and SDG 13 (Climate Action); exactly **4 environmental-benefit cards** covering carbon footprint reduction, campus heat reduction, soil erosion prevention and local biodiversity recovery. |
| **Gallery** | Exactly **8 photos** in a neat grid: **4 native Malaysian saplings** (for example Meranti or Cengal) and **4 Amphitheatre or past student green-activity photos**; captions must contain **fewer than 10 words**. |
| **Activities & Guidelines** | Exactly **4 event-day steps**, each with image and description: (1) registration and safety briefing, (2) soil preparation, (3) sapling planting and tagging, (4) watering and group photo; a list of items to bring, including suitable attire, water bottle and sunscreen. |
| **Developer** | Personal photograph, full name, student ID, program code, faculty name, email address and phone number. |

**Information still to confirm:** official event date and time, verified venue Google Maps URL, authorized event imagery, and the developer's own profile details. Do not present placeholders as confirmed facts.

### 2.2 Volunteer registration

Required input fields:

1. Student ID
2. Full name
3. Program code
4. Email address ending in `@student.uitm.edu.my`
5. Contact number
6. T-shirt size (dropdown)

Requirements:

- All fields are compulsory.
- Validate input on **both client and server**; browser validation alone is insufficient.
- Provide a **Clear** button to reset all fields immediately.
- Process the form with a **Java Servlet**.
- Insert data through **JDBC `PreparedStatement`**.
- Save an **automatic database timestamp**.
- Display a clear confirmation on successful registration.
- Handle invalid data and database errors without exposing technical details to visitors.

**Recommended enhancements (not separately prescribed):** prevent duplicate student IDs or email registrations, preserve safely validated input after a failed submission, and use the Post/Redirect/Get pattern to avoid resubmission on refresh.

### 2.3 Administrator portal

Current application: [Admin login](http://localhost:8080/uitm-green-campus/login), mapped to `/login`. Valid credentials are checked against stored bcrypt hashes and create an authenticated session for `/admin/dashboard`. Local development credentials are in ignored `tmp/admin-credentials.json`; see [provisioning instructions](database/README.md) for fresh databases. No admin link appears in public navigation.

Public navigation uses clean URLs: `/`, `/sdg`, `/activities`, `/gallery`, and `/developer`. Routes are relative to the deployed application context (currently `http://localhost:8080/uitm-green-campus`). JSP files render these routes through `WEB-INF/web.xml`; existing public `.jsp` URLs remain supported.

- **Login:** verify administrator credentials against the database.
- **Access control:** protect administrative routes with `HttpSession`; redirect unauthenticated users to login even if they enter a dashboard URL directly.
- **Dashboard:** list registered volunteers using **jQuery DataTables** with live search, column sorting, filtering and pagination.
- **Logout:** invalidate the session and return to the login screen.

**Recommended security improvements:** salted password hashes (for example BCrypt or Argon2, with a compatible library), session-ID rotation after login, secure cookie settings when using HTTPS, login-rate limiting, and output escaping. Do not store plaintext administrator passwords.

## 3. Technology stack

| Layer | Technology / current setup | Notes |
| --- | --- | --- |
| Editor | Visual Studio Code | No IntelliJ IDEA or NetBeans required. |
| Programming language | Java | Java 25.0.2 is installed locally. |
| Java runtime | JetBrains Runtime bundled with Android Studio | Located at `C:\Program Files\Android\Android Studio\jbr`. |
| Build tool | Apache Maven **3.10.1** | Builds a Java **WAR** application. |
| Servlet container | Apache Tomcat **10.1.62** | Uses Jakarta Servlet namespaces (`jakarta.servlet.*`). |
| Pages | JSP + HTML/CSS/JavaScript | JSP and Java Servlets are required by the assignment. |
| Backend | Java Servlets, JDBC | To be implemented. |
| Database | MySQL 8.0.30 via Laragon | `uitm_green_campus` at `127.0.0.1:3307`; JDBC connection and schema verified. |
| UI framework | Bootstrap 5 (recommended) | Optional styling tool, not a substitute for JSP/Servlets. |
| Admin table | jQuery DataTables | Required by the assignment; to be implemented. |

> **Java compatibility:** The machine runs JDK 25. A Java 21 compilation target can be configured in `pom.xml` later if desired; **do not assume this setting is already present**. Android Studio/Flutter may use their own Gradle JDK settings; avoid changing them unnecessarily.

## 4. Local project paths (Windows 11)

| Item | Local path |
| --- | --- |
| GitHub projects parent | `C:\Users\NAJID_NAJMUDDIN\Documents\GitHub` |
| **Project root** | `C:\Users\NAJID_NAJMUDDIN\Documents\GitHub\uitm-green-campus` |
| JDK / `JAVA_HOME` | `C:\Program Files\Android\Android Studio\jbr` |
| Maven home | `C:\Tools\apache-maven-3.10.1` |
| Tomcat home | `C:\Tools\apache-tomcat-10.1.62` |
| Compiled WAR | `target\uitm-green-campus.war` inside the project |
| Deployed WAR | `C:\Tools\apache-tomcat-10.1.62\webapps\uitm-green-campus.war` |
| Local web URL | `http://localhost:8080/uitm-green-campus/` |

The directory name `GitHub` **does not automatically mean the project is published to GitHub**. A remote repository and Git push are separate steps.

## 5. Prerequisites and verification

Install or verify:

- Java JDK with `java` and `javac` available.
- Maven with `mvn` available.
- Tomcat 10.1 extracted to the local tools folder.
- VS Code with **Extension Pack for Java** (recommended).
- MySQL through Laragon when database work begins.

Open **PowerShell** in VS Code and run:

```powershell
java -version
javac -version
mvn -version
$env:JAVA_HOME
```

The current setup previously returned Java **25.0.2** and Maven **3.10.1**. `JAVA_HOME` should point to the JDK root, not the `bin` subfolder.

If a fresh terminal cannot find Java, verify that the Windows **User environment variables** contain:

```text
JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
Path includes %JAVA_HOME%\bin
```

If a fresh terminal cannot find Maven, verify that `Path` includes:

```text
C:\Tools\apache-maven-3.10.1\bin
```

Restart VS Code or PowerShell after changing Windows environment variables.

## 6. Quick start — run the already deployed application

If the WAR has already been deployed and no application code has changed, **you do not need to build or copy it again**.

1. Open **PowerShell**.
2. Set Tomcat's location for this terminal session if `CATALINA_HOME` is not already configured:

   ```powershell
   $env:CATALINA_HOME = "C:\Tools\apache-tomcat-10.1.62"
   ```

3. Start Tomcat in the **foreground**:

   ```powershell
   & "$env:CATALINA_HOME\bin\catalina.bat" run
   ```

   Alternatively, the absolute-path form works without `CATALINA_HOME` being configured:

   ```powershell
   & "C:\Tools\apache-tomcat-10.1.62\bin\catalina.bat" run
   ```

4. **Keep this terminal open** while working. Closing it or pressing `Ctrl + C` stops the foreground Tomcat process.
5. Open [the application](http://localhost:8080/uitm-green-campus/). With the current WAR deployed, it should display the **UiTM Green Campus landing page**.

> **Do not start a second Tomcat process if one is already running on port 8080.** The `Test-Path` commands used during initial troubleshooting only checked for files; they are not required before every start.

### Check Tomcat and the application

Open a **second PowerShell terminal** while Tomcat is running:

```powershell
Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue
(Invoke-WebRequest -Uri "http://localhost:8080/uitm-green-campus/" -UseBasicParsing).StatusCode
```

An HTTP `200` response confirms that the current application responds successfully. Merely seeing a port in `Listen` state does not prove that the intended Tomcat application is working.

### Stop Tomcat

When running `catalina.bat run`, return to the Tomcat terminal and press **`Ctrl + C`**. This is the normal development workflow.

If Tomcat was started using `startup.bat` instead, use:

```powershell
& "C:\Tools\apache-tomcat-10.1.62\bin\shutdown.bat"
```

Choose **either** the foreground `run` workflow **or** the background `startup.bat` workflow; do not run both for the same Tomcat instance.

## 7. Build and deploy code changes

Use this process when Java Servlet classes, Maven dependencies or packaged resources change. It also works for changes to JSP/CSS, though a faster IDE-based deployment can be configured later.

### A. Stop Tomcat

Press `Ctrl + C` in the foreground Tomcat terminal. Ensure it has stopped before replacing the deployed application.

### B. Build the latest WAR

In a **different PowerShell terminal**:

```powershell
Set-Location "C:\Users\NAJID_NAJMUDDIN\Documents\GitHub\uitm-green-campus"
mvn clean package
Test-Path ".\target\uitm-green-campus.war"
```

Continue only when Maven reports **`BUILD SUCCESS`** and `Test-Path` returns **`True`**.

### C. Redeploy the WAR

Run the following **only after stopping Tomcat**:

```powershell
$tomcat = "C:\Tools\apache-tomcat-10.1.62"
$appFolder = Join-Path $tomcat "webapps\uitm-green-campus"

# Remove only this app's previously expanded deployment, if present.
if (Test-Path $appFolder) {
    Remove-Item -LiteralPath $appFolder -Recurse -Force
}

# Replace only this app's WAR.
Copy-Item ".\target\uitm-green-campus.war" (Join-Path $tomcat "webapps\uitm-green-campus.war") -Force
```

**Safety:** Never remove the entire Tomcat `webapps` directory. Keep user-uploaded content and database data out of the deployed webapp folder, because it can be replaced during redeployment.

### D. Start Tomcat and refresh

```powershell
& "C:\Tools\apache-tomcat-10.1.62\bin\catalina.bat" run
```

Then visit: <http://localhost:8080/uitm-green-campus/>

### What each command does

| Command | Purpose |
| --- | --- |
| `mvn clean package` | Cleans the previous build, compiles sources, executes configured tests, and creates the WAR. |
| `Copy-Item ...war ...\webapps\` | Copies the compiled app to Tomcat for deployment. |
| `catalina.bat run` | Runs Tomcat in the foreground, showing logs. |
| `Ctrl + C` | Stops the foreground Tomcat process. |
| `Test-Path` | Checks for files/folders; **does not start Tomcat**. |

The initial successful build reported **“No sources to compile”** and **“No tests to run”** because the application is still the generated starter template. These messages are not evidence that the planned business features are implemented or tested.

## 8. Project structure

### Currently generated starter (confirmed)

```text
uitm-green-campus/
├── .mvn/
├── pom.xml
├── src/
│   └── main/
│       └── webapp/
│           ├── index.jsp
│           └── WEB-INF/
│               └── web.xml
└── target/                    # Generated by Maven; do not commit
    └── uitm-green-campus.war
```

### Proposed structure as development progresses (not yet created)

```text
uitm-green-campus/
├── pom.xml
├── README.md
├── .gitignore
├── database/
│   └── uitm_green_campus.sql
├── src/
│   ├── main/
│   │   ├── java/my/edu/uitm/greencampus/
│   │   │   ├── controller/
│   │   │   │   ├── RegistrationServlet.java
│   │   │   │   ├── LoginServlet.java
│   │   │   │   ├── DashboardServlet.java
│   │   │   │   └── LogoutServlet.java
│   │   │   ├── dao/
│   │   │   │   ├── VolunteerDAO.java
│   │   │   │   └── AdminDAO.java
│   │   │   ├── model/
│   │   │   │   ├── Volunteer.java
│   │   │   │   └── Admin.java
│   │   │   ├── filter/
│   │   │   │   └── AuthenticationFilter.java
│   │   │   └── util/
│   │   │       └── DatabaseConnection.java
│   │   └── webapp/
│   │       ├── index.jsp
│   │       ├── awareness.jsp
│   │       ├── gallery.jsp
│   │       ├── activities.jsp
│   │       ├── developer.jsp
│   │       ├── register.jsp
│   │       ├── assets/
│   │       │   ├── css/
│   │       │   ├── js/
│   │       │   └── images/
│   │       └── WEB-INF/
│   │           ├── web.xml
│   │           └── views/admin/
│   │               ├── login.jsp
│   │               └── dashboard.jsp
│   └── test/java/             # Tests to add
└── target/                    # Maven build output
```

**Responsibilities:**

- **JSP:** displays pages and forms; do not put database credentials or substantial SQL logic in JSP.
- **Servlet:** handles requests, validation, authentication and routing.
- **DAO (Data Access Object):** performs JDBC operations using `PreparedStatement`.
- **Model:** represents volunteer/admin data.
- **Filter:** blocks unauthorized admin requests.
- **`WEB-INF`:** prevents browser requests from accessing internal JSP views directly; serve protected pages through an authenticated Servlet.

## 9. Maven configuration to add next

WAR packaging includes the JDBC DAOs, registration/login/dashboard/logout Servlets and supporting libraries. Java 17+ is required; Servlet API 6.0 is provided by Tomcat 10.1.

**Dependencies/configuration:**

| Dependency or plugin | Why it is needed | Important detail |
| --- | --- | --- |
| `jakarta.servlet:jakarta.servlet-api` | Servlet classes and filters | Use a Tomcat 10.1-compatible Servlet **6.0** API with Maven scope `provided`. |
| `com.mysql:mysql-connector-j` | JDBC driver for MySQL | Version `26.10.0` installed and tested against local MySQL 8.0.30. |
| Maven Compiler Plugin | Compile Java source | `maven.compiler.release=17`. |
| JUnit | Automated testing | Eight unit tests, six opt-in schema tests and two opt-in live HTTP tests. |

Tomcat 10.1 expects **`jakarta.servlet.*`**, not legacy **`javax.servlet.*`** imports. Keep `pom.xml` aligned with the Servlet container rather than adding an unrelated Java web framework.

## 10. Database implementation

Database `uitm_green_campus` has been created on Laragon MySQL at **127.0.0.1:3307**. A development admin has been provisioned with a generated password stored outside Git. The schema contains no fixed credentials or seed volunteers.

- Schema: `database/uitm_green_campus.sql`.
- dbdiagram.io source: `database/uitm_green_campus.dbml`.
- Defaults: `src/main/resources/database.properties`.
- JDBC helper: `src/main/java/my/edu/uitm/greencampus/config/DatabaseConnection.java`.
- Import, environment setup and test instructions: [database README](database/README.md).

`volunteers` stores the six required form fields, unique student ID/email and automatic `registered_at`. `admins` stores unique username, password hash, active status and automatic `created_at`. No foreign key is required between these independent tables.

Set `DB_USER` and, when required, `DB_PASSWORD` in the environment of the process starting Tomcat. `DB_HOST`, `DB_PORT` and `DB_NAME` override bundled development defaults. The helper sets UTC session time; dashboard formatting should use `Asia/Kuala_Lumpur`.

All 16 Java tests passed with database and live HTTP checks enabled. Browser checks cover submission, duplicate handling, login, dashboard filters/search/pagination/multi-column sorting, responsive layouts and logout. Synthetic test records are removed afterward. Start development with `./scripts/Start-Dev.ps1` after setting database credentials; this builds and serves the compiled application rather than the old source-only preview.

## 11. Request and data flows

### Volunteer registration

```text
Student opens the shared registration dialog
    ↓
Completes six required fields
    ↓
Client-side validation (quick feedback)
    ↓
RegistrationServlet (mandatory server-side validation)
    ↓
VolunteerDAO using JDBC PreparedStatement
    ↓
MySQL volunteers table (automatic timestamp)
    ↓
Success confirmation or safe validation/error message
```

### Admin portal

```text
Administrator opens login page
    ↓
LoginServlet verifies database account + password hash
    ↓
Valid login: create/rotate HttpSession
    ↓
AdminFilter checks protected requests and active account status
    ↓
DashboardServlet loads volunteers through VolunteerDAO
    ↓
jQuery DataTables displays/searches/sorts/filters/paginates
    ↓
LogoutServlet invalidates session and redirects to login
```

The dashboard uses protected server-side routes, session rotation, HttpOnly/SameSite cookies and CSRF-protected login/logout forms. Hiding the admin link is not the access-control mechanism.

## 12. Development roadmap

- [x] Install and verify Java JDK 25.0.2.
- [x] Install and verify Apache Maven 3.10.1.
- [x] Install and start Apache Tomcat 10.1.62.
- [x] Generate the Maven Web Application project in VS Code.
- [x] Build `target/uitm-green-campus.war` successfully.
- [x] Deploy the starter app and verify the `Hello World!` JSP page.
- [x] Configure Servlet API, JDBC driver and compiler settings in `pom.xml`.
- [x] Create and test working registration/admin Servlet endpoints.
- [x] Create the MySQL database and test JDBC connectivity on port 3307.
- [x] Implement shared public navigation and footer.
- [ ] Implement the five public pages with all prescribed content/media counts.
- [x] Implement the volunteer registration form, validation, Servlet and database insert.
- [x] Implement secure admin login, session filter and logout.
- [x] Implement the volunteer dashboard using jQuery DataTables.
- [x] Add and execute meaningful tests, including validation, CSRF, duplicates and session protection.
- [ ] Verify layout and accessibility on desktop and mobile.
- [ ] Create the final SQL import and video walkthrough.
- [ ] Package the required ZIP and submit to UFUTURE in Week 14.

## 13. Testing and acceptance checklist

### Public website

- [ ] All five required pages load with consistent navigation and footer.
- [ ] Home page contains the correct Amphitheatre photograph, event details, registration link and working Google Maps link opening in a new tab.
- [ ] SDG page has **2 SDG cards** and **4 benefit cards** with accurate text and relevant imagery.
- [x] Gallery displays **exactly 8 images** with captions under 10 words; native-tree identification limits are recorded in `docs/gallery-images.md`.
- [ ] Guidelines page shows **4 steps** with images and a bring-along checklist.
- [ ] Developer page contains all required personal details.
- [ ] Layout works on mobile and desktop; navigation, labels and images are accessible.

### Registration and database

- [x] Empty or invalid required inputs are rejected.
- [x] Non-UiTM-student email domains are rejected.
- [x] Clear button resets every input.
- [x] Valid registration is saved through a Java Servlet and parameterized JDBC query.
- [x] Timestamp is created automatically.
- [x] Database errors do not expose private configuration or SQL details (isolated database-unavailable checks passed).
- [x] Duplicate registrations are handled if uniqueness rules are enabled.

### Admin portal

- [x] Valid admin credentials work; invalid credentials fail safely.
- [x] Admin passwords are verified against hashes in the database.
- [x] Direct unauthenticated navigation to dashboard URLs redirects to login.
- [ ] Session invalidation on logout blocks further access, including using the Back button and refreshing protected routes.
- [x] jQuery DataTables supports searching, sorting, filtering and pagination.
- [x] Volunteer data is displayed accurately and safely escaped.

### Build and submission

- [ ] `mvn clean package` succeeds on a clean project checkout.
- [x] The WAR runs on Tomcat 10.1.
- [x] Database SQL file imports into a fresh MySQL database.
- [ ] README describes setup, configuration, running and troubleshooting accurately.
- [ ] Video demonstrates public pages, registration, database insertion, admin login, protected dashboard features and logout; explain key code paths.
- [ ] Submission ZIP contains the source project, SQL and video walkthrough.

## 14. Troubleshooting

| Symptom | Likely cause | Suggested action |
| --- | --- | --- |
| `java` / `javac` is not recognized | JDK `bin` is missing from PATH | Verify `JAVA_HOME` and `%JAVA_HOME%\bin`; restart terminal. |
| `mvn` is not recognized | Maven `bin` is missing from PATH | Verify `C:\Tools\apache-maven-3.10.1\bin`; restart terminal. |
| `CATALINA_HOME ... not defined correctly` | Wrong/missing Tomcat location | Set `$env:CATALINA_HOME = "C:\Tools\apache-tomcat-10.1.62"` and check `bin\catalina.bat` exists. |
| `ERR_CONNECTION_REFUSED` | No accessible server at port 8080 | Run `catalina.bat run`, keep terminal open, then verify port 8080. |
| Port 8080 already in use | Another process or Tomcat instance is listening | Identify the owning process before starting another Tomcat. |
| Root `/` works but `/uitm-green-campus/` returns 404 | Incorrect context path, WAR name, or deployment | Confirm WAR name, check Tomcat logs and extracted app directory. |
| HTTP 500 | JSP, Servlet, configuration or runtime error | Inspect foreground Tomcat logs, fix source, rebuild and redeploy. |
| `javax.servlet` vs `jakarta.servlet` errors | Incompatible API namespace/dependency | Use Jakarta Servlet API compatible with Tomcat 10.1. |
| MySQL `Communications link failure` | MySQL stopped or host/port incorrect | Start Laragon MySQL and check actual connection settings. |
| MySQL `Access denied` | Incorrect credentials or grants | Confirm user credentials and database privileges; do not hardcode passwords. |
| Site still shows old changes | Old WAR/expanded deployment | Stop Tomcat, rebuild, remove only this app's expanded folder, recopy WAR, restart. |

Useful diagnostics:

```powershell
# Check whether a process is listening on port 8080.
Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue

# Find which process owns the port (if there is a listener).
Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue |
    Select-Object LocalAddress, LocalPort, OwningProcess

# Check the deployed WAR and expanded app directory.
Test-Path "C:\Tools\apache-tomcat-10.1.62\webapps\uitm-green-campus.war"
Test-Path "C:\Tools\apache-tomcat-10.1.62\webapps\uitm-green-campus"

# View recent Tomcat log entries if necessary.
Get-ChildItem "C:\Tools\apache-tomcat-10.1.62\logs" | Sort-Object LastWriteTime -Descending | Select-Object -First 5
```

## 15. Assignment marking rubric

From the supplied CSC584 assignment:

| Criterion | Weight |
| --- | ---: |
| UI/UX & Navigation | 15% |
| Public Content & Media | 15% |
| Database & JDBC Logic | 20% |
| Admin Security & Sessions | 20% |
| Admin Dashboard | 20% |
| Submission & Video | 10% |
| **Total** | **100%** |

The three technical areas **Database & JDBC**, **Admin Security & Sessions**, and **Admin Dashboard** account for **60%** of the assessment. Prioritize correct functionality, validation, data handling and security alongside clean UI design.

## 16. Submission package and walkthrough

The lecturer requires **one ZIP** uploaded to **UiTM UFUTURE in Week 14**, containing **source code, SQL file, and a video walkthrough**. A practical proposed package is:

```text
CSC584_Individual_Assignment.zip
├── source-code/
│   └── uitm-green-campus/   # Source project (exclude target/)
├── database/
│   └── uitm_green_campus.sql
├── documentation/
│   └── README.md
└── video/
    └── walkthrough.mp4
```

### Recommended video sequence

1. Explain the project objective and required technology stack.
2. Show all five public pages, navigation, Google Maps link and prescribed images/cards.
3. Demonstrate volunteer registration including required field validation and success feedback.
4. Show the volunteer record in MySQL with its timestamp.
5. Demonstrate admin login and rejection of direct unauthorized dashboard access.
6. Demonstrate DataTables search, sorting, filtering, pagination and logout.
7. Briefly explain your main Servlet, DAO, `PreparedStatement`, `HttpSession` and authentication filter code.
8. Show successful build/deployment and describe how to import the SQL script.

Confirm the precise submission deadline and any additional lecturer instructions in UFUTURE.

## 17. Source control and safety

This project folder is inside a directory named `GitHub`, but publishing is optional and requires a separate repository setup. Before committing or uploading:

- Do **not** commit `target/` build artifacts, passwords, local secrets or real volunteer data.
- Use a `.gitignore` appropriate for Java/Maven, VS Code temporary files and local configuration.
- Avoid uploading private student contact information or developer details to a public repository without permission.
- Use official/appropriately licensed photographs and acknowledge sources when relevant.
- Keep production-style access controls on the admin portal even when testing locally.

## 18. Official references

- [Apache Maven](https://maven.apache.org/)
- [Apache Tomcat 10.1](https://tomcat.apache.org/tomcat-10.1-doc/)
- [Jakarta Servlet](https://jakarta.ee/specifications/servlet/)
- [MySQL Connector/J](https://dev.mysql.com/doc/connector-j/en/)
- [jQuery DataTables](https://datatables.net/)
- [Bootstrap](https://getbootstrap.com/)

---

**Next milestone:** Resolve remaining public-content evidence notes, prepare the video walkthrough and package the source/SQL/video submission ZIP. Exclude `tmp/`, local credentials and real volunteer records.
