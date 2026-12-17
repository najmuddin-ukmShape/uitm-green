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
| Home: real Amphitheatre banner photograph | Present | Full-width local photo banner shows the venue's stepped seating during Rhythmba 2024, credited and linked to UiTM NewsHub. The separate floating-island hero remains explicitly labelled concept art. Source and rights notes: `docs/venue-sources.md`. |
| Home: clear event title and venue | Present | Tree Planting Volunteer Program, Amphitheatre, UiTM Shah Alam appear in the event information. |
| Home: event date and time | Missing | Both remain "To be announced". Supply actual event details. |
| Home: Register as Volunteer button opens form | Present | Multiple buttons open the native registration dialog. |
| Home: overview explaining why FSKM chose Amphitheatre | Present as project rationale | Explains its role as the common point for registration, safety briefing and group photo before designated planting. Based on the assignment's activity sequence, with separately cited historical greening context from Rhythmba 2024; not an official FSKM statement. |
| Home: Amphitheatre Google Maps link opens new tab | Present | Both buttons use `https://maps.app.goo.gl/5VaSy5Rq6kdskYmx9`, extracted from the assignment PDF's hyperlink annotations. Verified HTTP 200 and redirect to Amphitheatre,UiTM Shah Alam at 3.068107, 101.501149. Both retain new-tab and noopener/noreferrer attributes. |
| SDG: two cards with image and description for SDG 15 and SDG 13 | Present | `sdg.jsp` contains two illustrated SVG cards explaining habitats/biodiversity and carbon/shade. |
| SDG: four environmental benefit cards with image/icon and description | Present | `sdg.jsp` contains four icon-and-text cards covering carbon, cooling, soil erosion and biodiversity. |
| Gallery: exactly eight images | Present | `gallery.jsp` has eight local photos in responsive grids. No additional photo banner is used. |
| Gallery: four native Malaysian saplings and four venue/green-activity photos | Activity category met; plant evidence qualified | Four young-tree/nursery photos: Meranti tembaga, Dipterocarpus at Danum Valley, Ketapang and Bakau. Four student planting photos show Oregon's 2018 Lower Umpqua event, clearly identified as such. The PDF permits past student green activities without specifying UiTM or Malaysia, so the overseas location alone is not a missing requirement. Plant sources use "seedlings"; Dipterocarpus is identified only to genus, and the mangrove identification follows Commons categorization. Strict sapling-stage/species verification remains unresolved; obtain clearly identified native sapling photos or lecturer confirmation. Native-range references and provenance: `docs/gallery-images.md`. |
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

1. Supply or approve the event date/time; resolve the Gallery's strict native-sapling evidence qualification. Venue photo, assignment Maps link and project rationale are now implemented.
2. Implement registration Servlet, server validation, JDBC PreparedStatement persistence, database timestamp and real success feedback.
3. Implement database-backed admin login, session protection, DataTables dashboard and logout.
4. Verify complete registration/admin flows, image counts and gallery caption lengths; prepare SQL export, source ZIP and walkthrough.

This is a source-and-local-browser assessment, not a lecturer's grade. No external database or separately maintained submission files were inspected.

## Public-page recheck and fixes (17 December 2026)

- Created baseline commit `6c1bba4` before further implementation. Remote `origin` points to `https://github.com/najmuddin-ukmShape/uitm-green.git`; no push performed.
- Re-extracted all four PDF pages and the embedded location link, rather than relying on prior audit summaries.
- Added a real, credited Amphitheatre photo banner, removed the venue concept illustration, added explicit venue rationale and replaced both Maps search queries with the assignment's exact link. Research evidence: `docs/venue-sources.md`.
- Verified all five routes at 320, 390, 768, 1100, 1440 and 1920px: 30 layouts, HTTP 200, no horizontal document overflow or JavaScript exceptions. All page photos decode successfully.
- Verified identical navigation links/footer, active-page state, unique IDs, 19 local fragment targets and five mobile menus. Nine registration-dialog flows passed (desktop on all pages, mobile on the four pages with a page registration CTA; Developer's narrow-screen header button is hidden).
- Verified two illustrated SDG cards, four benefits, four illustrated event steps, three packing items, eight gallery photos with captions under ten words, and the developer portrait/details/contact links.
- Desktop/mobile banner and rationale screenshots inspected. `mvn -o package` passed; Maven reports no Java tests.
- Public pages are not unconditionally complete: event date/time are still absent, and the Gallery's botanical evidence has the qualification above. Registration/database/admin remain separate unfinished requirements.
