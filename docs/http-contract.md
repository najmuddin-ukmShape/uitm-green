# Application HTTP contract

All paths are relative to `/uitm-green-campus`. Forms use UTF-8 and same-origin session cookies. Dynamic responses are not cached. Mutating requests require a session-bound `csrfToken` form field, obtained from a freshly loaded public page or login form.

| Method/path | Input | Successful response | Failure |
| --- | --- | --- | --- |
| `POST /register` | URL-encoded `studentId`, `fullName`, `programCode`, `email`, `phone`, `shirtSize`, `csrfToken` | `201` JSON `{ "message": "Registration successful. Thank you for volunteering!" }`, after MySQL commit | `400` validation, `403` expired/missing token, `409` duplicate student ID/email, `503` database unavailable. JSON contains a safe `message`; validation also includes field-keyed `errors`. |
| `GET /login` | None | `200` login form with CSRF token; authenticated users redirect to dashboard | No credentials in URLs |
| `POST /login` | URL-encoded `username`, `password`, `csrfToken` | `303` to `/admin/dashboard`; session ID rotated | `400` missing/oversized inputs; `401` invalid/inactive credentials; `403` invalid token; `429` rate limited; `503` database unavailable. HTML form displays generic feedback. |
| `GET /admin/dashboard` | Authenticated session | `200` rendered volunteer table, DataTables controls and logout form | Unauthenticated requests redirect to `/login`; unavailable DB renders safe `503` page |
| `POST /logout` | Session `csrfToken` | Session invalidated; `303` to `/login?loggedOut=1` | `403` invalid token; `GET` does not log out |

Registration is for one event: student IDs/emails are unique. Server normalizes names/IDs/phones with trim, program codes to uppercase and emails to lowercase. IDs are ten ASCII digits; codes have 2-5 letters and 3-4 digits; email must have one local part and exact `student.uitm.edu.my` domain; phone accepts 9-15 digits and optional formatting; size must match the dropdown. Length limits match schema. Controls in names are rejected. Browser form constraints are supplementary.

No public endpoint reads volunteers. Dashboard values are HTML-escaped. Passwords use bcrypt (cost 12); credentials are never returned. Sessions expire after 30 idle minutes and use HttpOnly, SameSite=Lax cookies; HTTPS requests receive Secure cookies. Deploy behind HTTPS outside local development. Existing public/legacy JSP routes remain available.
