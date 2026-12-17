# Public website implementation

The assignment PDF was read before implementation. This milestone replaces the starter JSP with a responsive multi-page public website inspired by the supplied ecology design. It uses the existing Maven/JSP application, plain CSS and JavaScript, without an additional frontend build system.

## Included

- Edge-to-edge layout without an outer green frame, large headline, locally stored forest-island concept artwork and three purpose cards.
- Shared page navigation, mobile menu, skip link, reduced-motion support and footer across Home, SDG & Awareness, Gallery, Activities & Guidelines, and Meet the Developer.
- Staggered hero entrances, gentle floating-island motion, scroll reveals and animated button arrows. Reduced-motion preferences disable animations. Ambient motion pauses when the hero is offscreen, the tab is hidden or the registration dialog is open. The visible motion control was removed at the user's request.
- Programme overview, organizer, venue rationale and the assignment-supplied Google Maps location opening in a new tab on Home. A full-width Amphitheatre photograph from UiTM NewsHub is labelled Rhythmba 2024 and credited to its source. Home keeps only a concise event preview; SDG goals, event steps and the bring-along list live on their dedicated pages.
- Native registration dialog with six required fields, student-email validation, Clear action and explicit preview feedback. No form data is transmitted or stored.
- Event date and time marked as to be announced.
- Illustrated packing checklist for outdoor attire/closed-toe shoes, a refillable water bottle and sunscreen, with visible bullets and a stacked mobile layout.
- Separate SDG page with two illustrated goal cards and four environmental benefits; separate Activities page with four illustrated steps and the packing list. Home links to these focused pages instead of repeating their full content.
- Gallery with exactly eight local photographs: four native tree nursery/seedling photos and four past student tree-planting photos, each caption under ten words. Activity photos show Oregon students in 2018 and are identified accordingly. Expandable credits contain authors, sources, licences and native-range references.

- Meet the Developer includes the supplied name, student ID, program code, faculty, email and phone, shared navigation/footer, responsive profile layout and scroll reveals. The supplied personal portrait is stored locally and displayed beside the introduction, followed by academic and contact panels.
- Contact-number validation requires 9-15 actual digits, permits an optional leading + and single spaces/hyphens between digits, and rejects malformed separator-only input such as `0--------`. Custom error state clears on correction/reset. Run `node --test --test-isolation=none tests/contact-validation.test.cjs` for regression checks.

## Still required for the full assignment

See `docs/requirements-audit.md` for the detailed requirement-by-requirement assessment against the assignment PDF.

All five public pages now exist. Add the JDBC registration Servlet, database and protected administrator portal. Supply or approve the event date/time. The real venue banner, assignment Maps link and brief-based venue rationale are implemented; evidence is in `docs/venue-sources.md`. The generated landscape remains decorative concept artwork. Gallery's student-activity references meet the permitted category, but strict native-sapling stage/species verification remains qualified in `docs/requirements-audit.md`.

## Files and preview

- Pages: `src/main/webapp/index.jsp`, `src/main/webapp/sdg.jsp`, `src/main/webapp/activities.jsp`, `src/main/webapp/gallery.jsp`, `src/main/webapp/developer.jsp`
- Shared fragments: `src/main/webapp/WEB-INF/includes/*.jspf` (each explicitly UTF-8)
- Styles: `src/main/webapp/assets/css/landing.css`, `src/main/webapp/assets/css/pages.css`, `src/main/webapp/assets/css/developer.css`
- Interactions: `src/main/webapp/assets/js/landing.js`
- Generated artwork: `src/main/webapp/assets/images/green-campus-island.png`
- Favicon: `src/main/webapp/assets/images/leaf.svg`
- Gallery photos: `src/main/webapp/assets/images/gallery/`; provenance: `docs/gallery-images.md`
- Venue banner: `src/main/webapp/assets/images/amphitheatre-rhythmba-2024.jpeg`; provenance: `docs/venue-sources.md`

Build with `mvn package`. The resulting `target/uitm-green-campus.war` can be deployed using the existing README instructions. The current development preview runs at `http://localhost:8080/uitm-green-campus/` using an isolated Tomcat base under `target/dev-tomcat`; it reads the JSP and assets directly from `src/main/webapp`. This temporary development instance does not update the older WAR in the shared Tomcat installation. Do not run `mvn clean` while this preview is running because its Tomcat base is inside `target`.

Typography uses Google Fonts (Manrope and DM Sans), with Segoe UI and sans-serif fallbacks if unavailable. All imagery is local.

## Verification

- Maven WAR packaging succeeded offline using the existing dependency cache. The sandbox prevented Maven from creating lock files in the user cache; verification used `mvn -o -Daether.syncContext.named.factory=noop package` for this single build only, without changing project Maven settings.
- JavaScript passed `node --check`.
- HTTP 200 from Tomcat, with the JSP year expression rendered rather than exposed as source.
- Desktop page and registration dialog visually reviewed in Chrome; no console messages were present during inspection.
- Required-field rejection, valid preview feedback and all-field reset verified with synthetic test details.
- 400px mobile layout, menu expansion, menu dismissal after navigation and event-section navigation visually checked.

### Full-width and motion verification (17 December 2026)

- `mvn -o package` and `node --check src/main/webapp/assets/js/landing.js` passed. Maven reports no automated project tests.
- Live Tomcat preview returned HTTP 200 at viewport widths 320, 390, 600, 768, 1024, 1440 and 1920px. The site shell matched the viewport width at each size, without horizontal document overflow.
- Chrome screenshots visually checked at 390px and 1440px.
- Browser checks confirmed hero entrance animations, scroll reveals and runtime reduced-motion changes. Reduced motion cancelled active animations.
- Mobile menu opening, dismissal after event navigation, registration dialog, valid preview feedback, Clear and Escape dismissal passed. No JavaScript page errors were reported.

### Separate public pages verification (17 December 2026)

- All four JSP routes returned HTTP 200. Checked 320, 390, 600, 768, 900, 901, 1024, 1440 and 1920px widths without horizontal document or header overflow.
- Verified two SDG cards/four benefits on SDG, four steps/three packing items on Activities, and eight loaded photographs with captions under ten words on Gallery.
- Verified shared navigation, active-page state after scrolling, mobile navigation and Escape dismissal, registration-dialog opening/focus return, unique IDs, and 27 local links/fragment targets.
- Checked normal and reduced-motion modes without JavaScript errors. Explicit UTF-8 directives on shared fragments preserve arrows, punctuation and the copyright symbol.
- Desktop/mobile screenshots visually inspected. `mvn -o package` and `node --check src/main/webapp/assets/js/landing.js` passed; Maven has no automated project tests.

## Generated asset provenance

Created with the built-in image generation tool. The output was copied into the project and is identified on the page as concept artwork. The purpose-card images are CSS crops of the same artwork.

Final generation prompt:

> Use case: stylized-concept. Asset type: website hero artwork, landscape 1536x1024. Create a beautiful photorealistic miniature floating tropical garden island isolated against a pure warm white (#fafcf8) studio sky. The island has a majestic lush Malaysian rain tree, smaller tropical trees and palms, soft grassy terraces, a winding light stone path, a small stream and waterfall falling off rugged limestone cliffs. Include a subtle curved outdoor amphitheatre made of pale stone tucked into the landscape and tiny newly planted saplings. This is imaginative eco-campus concept art, not a real location. Whole island visible, centered slightly right, generous white space to left, soft mist at bottom fading perfectly into white. Sophisticated architectural visualization, detailed organic foliage, natural sunlight, peaceful airy atmosphere, realistic rich forest green and soft lime green. No text, no logos, no labels, no UI, no border.

## Developer portrait and layout update

- Replaced the separate generic hero and portrait placeholder with a portrait-led introduction, academic profile, contact panel and concise project overview.
- User-supplied photo: `assets/images/mohamad-najmuddin.jpg`, copied unchanged from the supplied JPEG; display framing uses CSS.
- Verified 11 viewport widths from 320px to 2560px, portrait decoding, navigation, mobile menu, registration dialog, invalid/corrected phone input and reduced motion. No horizontal overflow or JavaScript exceptions detected. Desktop and mobile screenshots inspected.
- JavaScript syntax check and Maven WAR packaging pass.

### Profile details refinement

The academic/contact section now has a grouped heading, academic icon, highlighted student ID and program tiles, separated faculty/university rows, and full-card email/phone actions. Narrow screens stack the panels and the ID tiles where needed. Browser checks at 11 widths (320-2560px) found no clipped text, horizontal overflow or JavaScript errors; navigation, registration and reduced motion still pass.
