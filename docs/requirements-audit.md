# CSC584 assignment requirements audit

Reviewed: 17 December 2026.

Source: `CSC584 INDIVIDUAL ASSIGNMENT SEP 2026-FEB 2027.docx.pdf`, Detailed Requirements, pages 1-2. Submission requirements and rubric also checked.

## Verdict

**Partially implemented; not assignment-complete.** Five public JSP pages now exist: Home, SDG & Awareness, Activities & Guidelines, Gallery, and Meet the Developer. They share navigation, footer and a client-side registration preview. The Developer page now includes the supplied personal portrait; backend/admin features remain missing. A successful WAR build does not establish functional registration, database processing or administrator access.

## Evidence inspected

- `src/main/webapp/index.jsp`, `sdg.jsp`, `activities.jsp`, `gallery.jsp`, `developer.jsp`: five authored public pages. Shared content, navigation, footer and registration fragments live under `WEB-INF/includes`.
- `src/main/webapp/assets/js/landing.js`: opens the dialog, validates the name, cancels submission with `preventDefault()`, and explicitly reports that nothing is sent or saved.
- `src/main/webapp/assets/css/landing.css`: responsive layouts and animation rules.
- `src/main/webapp/WEB-INF/web.xml`: display-name configuration only; no application servlet or security configuration.
- `pom.xml`: WAR build with JUnit; no authored Servlet/JDBC implementation found in `src`.
- Repository file inspection found no SQL script, admin application or submission video/ZIP. Tomcat-generated JSP Java files are compiled JSP output, not the required registration Servlet.

## Part 1: Public website

| Requirement | Status | Current evidence / remaining work |
| --- | --- | --- |
| Five public pages | Present | All five public JSP routes exist, including `developer.jsp` (Meet the Developer). |
| Consistent navigation and footer on every page | Present on implemented pages | Shared JSP fragments provide identical navigation/footer and page-specific `aria-current="page"` states. Developer also includes these shared fragments. |
| Home: real Amphitheatre banner photograph | Missing | Floating-island art and venue illustration are concepts, explicitly labelled. Neither is a photograph of the actual venue. |
| Home: clear event title and venue | Present | Tree Planting Volunteer Program, Amphitheatre, UiTM Shah Alam appear in the event information. |
| Home: event date and time | Missing | Both remain "To be announced". Supply actual event details. |
| Home: Register as Volunteer button opens form | Present | Multiple buttons open the native registration dialog. |
| Home: overview explaining why FSKM chose Amphitheatre | Partial | Overview describes the initiative and venue as a gathering point. Add an explicit, accurate explanation of FSKM's venue choice. |
| Home: Amphitheatre Google Maps link opens new tab | Partial | Links use `target="_blank"` and `rel="noopener noreferrer"`, but point to a Maps search query. Verify and use the intended venue's exact Maps location. |
| SDG: two cards with image and description for SDG 15 and SDG 13 | Present | `sdg.jsp` contains two illustrated SVG cards explaining habitats/biodiversity and carbon/shade. |
| SDG: four environmental benefit cards with image/icon and description | Present | `sdg.jsp` contains four icon-and-text cards covering carbon, cooling, soil erosion and biodiversity. |
| Gallery: exactly eight images | Present | `gallery.jsp` has eight local photos in responsive grids. No additional photo banner is used. |
| Gallery: four native Malaysian saplings and four venue/green-activity photos | Implemented with reference photos | Four young-tree/nursery photos: Meranti tembaga, Dipterocarpus at Danum Valley, Ketapang and Bakau. Four student planting photos show Oregon's 2018 Lower Umpqua event, clearly identified as such. Source plant descriptions use "seedlings"; Dipterocarpus is identified only to genus, and the mangrove identification follows Commons categorization. Native-range references and full provenance are in the Gallery credits and `docs/gallery-images.md`. Use UiTM-specific activity photos if the lecturer expects local event documentation. |
| Gallery: captions under ten words | Present | All eight captions contain fewer than ten words. |
| Activities: four illustrated event steps | Present | `activities.jsp` covers check-in/safety briefing at the Amphitheatre, soil preparation in designated areas, planting/tagging with student details, and watering/group photo on the Amphitheatre steps. |
| Activities: bullet list of attire, water bottle and sunscreen | Present | `activities.jsp` includes an unordered list with visible bullets, illustrations and all three essentials. |
| Developer: personal photo and six details | Present | `developer.jsp` displays the user-supplied name, student ID, program code, email and phone, plus faculty and university. The supplied personal portrait is stored locally and shown in the redesigned introduction, with academic and contact details below. |

## Part 2: Registration and database

| Requirement | Status | Current evidence / remaining work |
| --- | --- | --- |
| Six required fields | Present | Student ID, full name, program code, student email, contact number and T-shirt dropdown are in the preview form. |
| All fields compulsory; invalid input blocked | Partial | HTML constraints and JavaScript provide client-side checks, including student-email domain and blank-name checks. The phone pattern now rejects `0--------` and requires 9-15 actual digits with an optional leading + and single spaces/hyphens between digits; regression tests cover valid formats, digit bounds and malformed values. No server-side submission validation exists. Validate all fields and allowed values again in the eventual Servlet. |
| Java Servlet and JDBC PreparedStatement save to MySQL | Missing | Submission is deliberately cancelled in JavaScript. No application Servlet, JDBC persistence or schema exists. |
| Automatic database timestamp | Missing | No persisted registrations or timestamp column. |
| Clear registration success message | Missing | Feedback only confirms preview checks. It is not a successful saved registration. |
| Clear button empties inputs | Present | Native reset empties the form, restores the dropdown placeholder and clears feedback/validation state. |

## Part 3: Admin portal

| Requirement | Status | Remaining work |
| --- | --- | --- |
| Secure admin login checked against database | Missing | Implement login and database-backed credential verification. |
| HttpSession protection and immediate redirect for unauthenticated dashboard access | Missing | Implement session creation and access enforcement on protected routes. |
| jQuery DataTables showing registered volunteers | Missing | Implement database retrieval and dashboard with live search, sorting, filtering and pagination. |
| Logout ends session and returns to login | Missing | Implement session invalidation and redirect. |

## Submission

The PDF requires a Week 14 UFUTURE ZIP containing source code, SQL file and video walkthrough. Source and a buildable WAR exist; no SQL script, video or submission ZIP was found in this checkout.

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

1. Obtain a real venue banner, event schedule and exact Maps location; confirm the venue-choice explanation.
2. Implement registration Servlet, server validation, JDBC PreparedStatement persistence, database timestamp and real success feedback.
3. Implement database-backed admin login, session protection, DataTables dashboard and logout.
4. Verify complete registration/admin flows, image counts and gallery caption lengths; prepare SQL export, source ZIP and walkthrough.

This is a source-and-local-browser assessment, not a lecturer's grade. No external database or separately maintained submission files were inspected.
