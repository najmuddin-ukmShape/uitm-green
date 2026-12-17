# CSC584 assignment requirements audit

Reviewed: 17 December 2026.

Source: `CSC584 INDIVIDUAL ASSIGNMENT SEP 2026-FEB 2027.docx.pdf`, Detailed Requirements, pages 1-2. Submission requirements and rubric also checked.

## Verdict

**Core public and backend flows implemented; submission not complete.** Five public JSP pages share navigation, footer and database-backed registration. Servlet/JDBC persistence, server validation, bcrypt login, protected DataTables dashboard and logout pass live MySQL/Tomcat tests. All four displayed plant photos now have sapling descriptions and Malaysian native-range references; mixed Rhu category metadata is disclosed. Real-photo hero placement notes below remain. Video walkthrough and submission ZIP are pending.

## Evidence inspected

- `src/main/webapp/index.jsp`, `sdg.jsp`, `activities.jsp`, `gallery.jsp`, `developer.jsp`: five authored public pages. Shared content, navigation, footer and registration fragments live under `WEB-INF/includes`.
- `src/main/webapp/assets/js/landing.js`: validates the dialog and posts URL-encoded fields/CSRF to `/register`; reports persisted success, validation errors, duplicates or temporary failures.
- `src/main/webapp/assets/css/landing.css`: responsive layouts and animation rules.
- `src/main/webapp/WEB-INF/web.xml`: clean public routes, Servlet mappings and an authentication filter protecting `/admin/*`; HttpOnly cookies, cookie-only session tracking and 30-minute idle timeout.
- `pom.xml`: WAR build with JUnit and MySQL Connector/J. `DatabaseConnection` reads development defaults (port 3307) and environment credentials; six opt-in JDBC integration tests pass.
- `database/uitm_green_campus.sql` and matching DBML define the implemented database. Authored Servlets and DAOs in `src/main/java` implement registration, login, dashboard and logout. No submission video/ZIP exists yet.

## Part 1: Public website

| Requirement | Status | Current evidence / remaining work |
| --- | --- | --- |
| Five public pages | Present | All five public JSP routes exist, including `developer.jsp` (Meet the Developer). |
| Consistent navigation and footer on every page | Present on implemented pages | Shared JSP fragments provide identical navigation/footer and page-specific `aria-current="page"` states. Developer also includes these shared fragments. |
| Home: real Amphitheatre banner photograph | Present; hero placement interpretation remains | Local venue-section photo shows the stepped seating during Rhythmba 2024, credited and linked to UiTM NewsHub. The opening floating-island hero remains explicitly labelled concept art; the rubric's "hero banner" wording may require the real photo there. Source and rights notes: `docs/venue-sources.md`. |
| Home: clear event title and venue | Present | Tree Planting Volunteer Program, Amphitheatre, UiTM Shah Alam appear in the event information. |
| Home: event date and time | Present as demo data | User requested a dummy schedule: 16 January 2027, 8:00 AM-12:00 PM MYT. Event card is labelled "Demo schedule"; these are not organiser-confirmed details. |
| Home: Register as Volunteer button opens form | Present | Multiple buttons open the native registration dialog. |
| Home: overview explaining why FSKM chose Amphitheatre | Present as project rationale | Explains its role as the common point for registration, safety briefing and group photo before designated planting. Based on the assignment's activity sequence, with separately cited historical greening context from Rhythmba 2024; not an official FSKM statement. |
| Home: Amphitheatre Google Maps link opens new tab | Present | All three links use `https://maps.app.goo.gl/5VaSy5Rq6kdskYmx9`, extracted from the assignment PDF's hyperlink annotations. Verified HTTP 200 and redirect to Amphitheatre,UiTM Shah Alam at 3.068107, 101.501149. All retain new-tab and noopener/noreferrer attributes. |
| SDG: two cards with image and description for SDG 15 and SDG 13 | Present | `sdg.jsp` contains two illustrated SVG cards explaining habitats/biodiversity and carbon/shade. |
| SDG: four environmental benefit cards with image/icon and description | Present | `sdg.jsp` contains four icon-and-text cards covering carbon, cooling, soil erosion and biodiversity. |
| Gallery: exactly eight images | Present | `gallery.jsp` has eight local photos in responsive grids. No additional photo banner is used. |
| Gallery: four native Malaysian saplings and four venue/green-activity photos | Present with source-described saplings | Java plum, Kerdas, Rhu and Mengkundor have source descriptions explicitly identifying saplings, species identification and Malaysian native-range references. Rhu also has a seedlings category; that metadata conflict is disclosed in field notes and provenance rather than treating growth stage as independently measured. Four student planting photos show Oregon's 2018 Lower Umpqua event, clearly identified as such. Provenance and licences: `docs/gallery-images.md`. |
| Gallery: captions under ten words | Present | All eight captions contain fewer than ten words. |
| Activities: four illustrated event steps | Present | `activities.jsp` covers check-in/safety briefing at the Amphitheatre, soil preparation in designated areas, planting/tagging with student details, and watering/group photo on the Amphitheatre steps. |
| Activities: bullet list of attire, water bottle and sunscreen | Present | `activities.jsp` includes an unordered list with visible bullets, illustrations and all three essentials. |
| Developer: personal photo and six details | Present | `developer.jsp` displays the user-supplied name, student ID, program code, email and phone, plus faculty and university. The supplied personal portrait is stored locally and shown in the redesigned introduction, with academic and contact details below. |

## Part 2: Registration and database

| Requirement | Status | Current evidence / remaining work |
| --- | --- | --- |
| Six required fields | Present | Student ID, full name, program code, student email, contact number and T-shirt dropdown are in the live form. |
| All fields compulsory; invalid input blocked | Implemented | `Registration` validates all six fields independently of browser checks, normalizes program/email values and enforces lengths, exact student-email domain, phone digit/format rules and allowed sizes. CSRF, duplicate IDs/emails and malformed input are rejected with clear feedback. |
| Java Servlet and JDBC PreparedStatement save to MySQL | Implemented | `RegistrationServlet` and `VolunteerDao` persist all fields on MySQL port 3307. Live HTTP/JDBC and browser tests verify stored records. |
| Automatic database timestamp | Implemented | `volunteers.registered_at` uses `DEFAULT CURRENT_TIMESTAMP`, verified after real form submission; dashboard formats UTC data in MYT. |
| Clear registration success message | Implemented | Dialog reports success only after the database insert succeeds and resets visible fields. Duplicate/error responses retain entered data. |
| Clear button empties inputs | Present | Native reset empties the form, restores the dropdown placeholder and clears feedback/validation state. |

## Part 3: Admin portal

| Requirement | Status | Remaining work |
| --- | --- | --- |
| Secure admin login checked against database | Implemented | `/login` checks a PreparedStatement lookup and bcrypt cost-12 hash, rejects inactive accounts, rotates the session ID, protects POST with CSRF and limits attempts per client IP. |
| HttpSession protection and immediate redirect for unauthenticated dashboard access | Implemented | `AdminFilter` redirects anonymous requests to `/login` and rechecks active account status. Session expiration is 30 minutes; dynamic responses are no-store. |
| jQuery DataTables showing registered volunteers | Implemented | Styled dashboard renders escaped records with live search, multi-column sorting, program/size filters, page length and numbered pagination. Dependencies are served locally. |
| Logout ends session and returns to login | Implemented | CSRF-protected POST invalidates the session and redirects to login. Subsequent protected requests are rejected. |

## Submission

The PDF requires a Week 14 UFUTURE ZIP containing source code, SQL file and video walkthrough. Source, a buildable WAR and an imported SQL schema exist; video and submission ZIP remain pending.

## Verification performed

- Extracted the PDF text locally and compared it with authored source files.
- Browser confirmed two SDG cards, four environmental benefits, four event steps, three packing items and six required form controls.
- Empty form and non-student email were rejected; valid synthetic details produced preview-only feedback; Clear emptied every field and hid feedback. That earlier check exposed malformed-phone acceptance; the subsequent fix and automated regression checks are recorded below.
- Packing layout checked at 320, 390, 600, 768, 1024, 1440 and 1920px without horizontal overflow; desktop/mobile screenshots inspected.
- `mvn -o package` passed. Maven reports no Java tests. These checks do not verify missing backend/admin features.
- After adding separate pages: all four JSP routes, 36 responsive layouts (320-1920px), page-active navigation, mobile menus/dialogs, normal/reduced motion, UTF-8 fragment output, 27 internal links and fragment targets passed browser checks. Gallery's eight images loaded and all captions stayed below ten words. Desktop/mobile screenshots inspected; WAR packaging and JavaScript syntax check passed again.

### Contact validation and Developer page update

- Added the fifth public page, shared header/mobile-menu/footer links, and the supplied developer details. The supplied personal photo has since been added in the portrait-led redesign.
- Two Node regression tests cover valid/invalid contact-number cases, including `0--------`, separator placement, digit-count boundaries and maximum formatted length. Both pass.
- JavaScript syntax check and Maven WAR packaging pass. Maven still has no Java tests; Node tests run separately.
- All five local JSP routes return HTTP 200, each with one active navigation link, the Developer link and the updated shared phone constraint. Developer desktop hero/profile visually inspected in Chrome.

### Developer redesign verification

- User-supplied portrait copied unchanged into local assets; no placeholder remains.
- Browser checks at 320, 390, 600, 700, 768, 1000, 1100, 1280, 1440, 1920 and 2560px passed: no horizontal overflow, portrait decoded, mobile navigation and registration dialog functional, malformed phone rejected and corrected phone accepted.
- Reduced-motion support passed; no JavaScript exceptions recorded. Desktop/mobile screenshots inspected. JavaScript syntax and Maven WAR build pass.

## Recommended completion order

1. Resolve the rubric's real-photo hero placement interpretation. Gallery now uses source-described saplings, with the Rhu category caveat documented. Demo date/time is implemented; confirm organiser details before a real event launch.
2. Confirm event details if replacing the labelled demo schedule for a real programme.
3. Prepare the video walkthrough demonstrating the implemented registration/admin flows.
4. Package source, SQL and walkthrough; exclude local credentials and real volunteer records.

This is a source-and-local-browser assessment, not a lecturer's grade. No external database or separately maintained submission files were inspected.

## Public-page recheck and fixes (17 December 2026)

- Created baseline commit `6c1bba4` before further implementation. Remote `origin` points to `https://github.com/najmuddin-ukmShape/uitm-green.git`; baseline and subsequent commit `e34295b` were pushed. Later refinements remain local.
- Re-extracted all four PDF pages and the embedded location link, rather than relying on prior audit summaries.
- Added a real, credited Amphitheatre photo banner, removed the venue concept illustration, added explicit venue rationale and replaced both Maps search queries with the assignment's exact link. Research evidence: `docs/venue-sources.md`.
- Verified all five routes at 320, 390, 768, 1100, 1440 and 1920px: 30 layouts, HTTP 200, no horizontal document overflow or JavaScript exceptions. All page photos decode successfully.
- Verified identical navigation links/footer, active-page state, unique IDs, 19 local fragment targets and five mobile menus. Nine registration-dialog flows passed (desktop on all pages, mobile on the four pages with a page registration CTA; Developer's narrow-screen header button is hidden).
- Verified two illustrated SDG cards, four benefits, four illustrated event steps, three packing items, eight gallery photos with captions under ten words, and the developer portrait/details/contact links.
- Desktop/mobile banner and rationale screenshots inspected. `mvn -o package` passed; Maven reports no Java tests.
- Subsequent updates added the requested demo schedule and trialled four alternative sapling photos. The user then requested the original photos/design, now restored with matching credits. Backend functionality has since been connected; current evidence follows.

### Alternative sapling verification (before original-photo restoration)

- Replaced all four plant photos; checked explicit sapling descriptions, species identification, reuse licences and separate Malaysian native-range references. Updated scientific-name captions, alt text and eight source credits.
- Chrome checks passed at 320, 390, 768, 1100, 1440 and 1920px: exactly eight images, four native-sapling photos, correct intrinsic dimensions, captions under ten words, expandable credits, eight working full-frame image links, no horizontal overflow or JavaScript errors.
- Desktop/mobile crops and captions visually inspected. `mvn -o package` passed; Maven reports no Java tests.

## Connected backend verification (17 December 2026)

- All 16 Java tests pass with schema and HTTP integration enabled against MySQL 8.0.30 on port 3307 and Tomcat 10.1.62. Tests cover field validation, bcrypt limits, throttling, escaped output, database constraints/timestamps, CSRF, successful persistence, duplicate feedback, session rotation, inactive accounts and logout protection.
- Browser verification exercises real dialog submission/reset, duplicate response, password toggle/login, 13 records across DataTables pages, search, combined program/size filters, multi-column sorting and logout. Login also works without JavaScript.
- Dashboard widths 320, 390, 768 and 1440px pass without document overflow or JavaScript exceptions; desktop/mobile screenshots inspected. Two existing contact-validation regression tests pass.
- Synthetic records are removed after verification. Development admin credentials are generated locally and stored in ignored `tmp/admin-credentials.json`, not source control. Runtime setup: `database/README.md`; contract: `docs/http-contract.md`.
- An isolated Tomcat instance with an unreachable database returned safe HTTP 503 responses for registration and login, without SQL/connection details. The normal MySQL service was not stopped. All six public/login routes also passed 12 mobile/desktop layout checks.

## Gallery identification update (17 December 2026)

- Replaced Danum Valley and Bakau with documented Kerdas and Mengkundor saplings; retained Meranti, Ketapang and the four student-activity photographs. Updated alt text, captions, intrinsic dimensions, credits and native-range references.
- Chrome checks passed at 320, 390, 768 and 1440px: eight decoded images, eight working full-frame links, captions under ten words, matching image dimensions, expandable credits and no horizontal overflow or JavaScript errors. Desktop/mobile screenshots visually inspected.
- `mvn -o -DskipTests package` passed. Java tests were not rerun for this content-only change. Meranti/Ketapang growth-stage terminology remains an interpretation point.

### Follow-up: source-described saplings throughout

- Replaced Meranti and Ketapang with Java plum and Rhu, keeping Kerdas, Mengkundor and the four activity photos. All four plant sources explicitly use sapling terminology. Updated captions, alt text, dimensions, credits and native-range links; disclosed Rhu's conflicting seedlings category in field notes.
- Chrome checks passed at 320, 390, 768 and 1440px: eight decoded photos and working full-frame links, correct image dimensions, captions under ten words, updated credits, no horizontal overflow or JavaScript errors. Desktop/mobile screenshots inspected.
- `mvn -o -DskipTests package` passed; Java tests were not rerun for this content-only follow-up.
