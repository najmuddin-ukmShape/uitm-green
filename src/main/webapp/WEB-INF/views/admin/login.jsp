<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ page import="my.edu.uitm.greencampus.web.Html" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#fafcf8">
    <meta name="robots" content="noindex, nofollow">
    <title>Admin Login | UiTM Green Campus</title>
    <link rel="icon" href="<%= request.getContextPath() %>/assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/landing.css?v=25">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/login.css?v=5">
    <script src="<%= request.getContextPath() %>/assets/js/login.js?v=3" defer></script>
    <script src="<%= request.getContextPath() %>/assets/js/admin-motion.js?v=1" defer></script>
</head>
<body class="login-page">
    <a class="skip-link" href="#login-main">Skip to sign in</a>
    <header class="login-header">
        <a class="brand" href="<%= request.getContextPath() %>/" aria-label="UiTM Green Campus home">
            <span class="brand-mark"><svg viewBox="0 0 40 40" aria-hidden="true"><path d="M32 7C12 4 5 13 8 25c3 12 23 13 25-1 1-6 0-12-1-17Z"/><path d="m14 17 12 13M19 22l1-8M24 27l7-1"/></svg></span>
            <span>Green Campus<small>UNIVERSITI TEKNOLOGI MARA</small></span>
        </a>
        <a class="login-home-link" href="<%= request.getContextPath() %>/"><span aria-hidden="true">&larr;</span> Back to website</a>
    </header>
    <main class="login-layout" id="login-main">
        <section class="login-context" aria-labelledby="admin-context-title">
            <p class="eyebrow">FSKM / ORGANISER ACCESS</p>
            <h2 id="admin-context-title">Green Campus<br><span>administration.</span></h2>
            <p class="login-context-description">Supporting the people behind our tree planting volunteer programme.</p>
            <svg class="login-botanical" viewBox="0 0 400 250" fill="none" aria-hidden="true">
                <path d="M199 242V78m0 79C124 155 78 120 72 50c77 0 131 34 127 107Zm0-43c0-58 40-92 109-98 0 63-40 105-109 98Zm0 91c62 0 101-31 112-89-65 0-108 33-112 89Z"/>
                <path d="m104 77 95 80m81-113-81 70m84 30-84 61M23 242h354"/>
            </svg>
            <div class="login-context-footer"><span>Faculty of Computer and<br>Mathematical Sciences</span><span>UiTM<br>Shah Alam</span></div>
        </section>
        <section class="login-form-panel" aria-labelledby="login-title">
            <div class="login-form-inner">
                <p class="eyebrow">ADMIN PORTAL</p>
                <h1 id="login-title">Admin sign in</h1>
                <p class="login-introduction">Enter your organiser account details.</p>
                <form id="admin-login-form" method="post" action="<%= request.getContextPath() %>/login">
                    <input type="hidden" name="csrfToken" value="${csrfToken}">
                    <div class="form-grid login-fields">
                        <div class="login-field">
                            <label for="admin-username">Username</label>
                            <input id="admin-username" name="username" type="text" autocomplete="username" autocapitalize="none" spellcheck="false" maxlength="100" placeholder="Your username" required>
                        </div>
                        <div class="login-field">
                            <label for="admin-password">Password</label>
                            <div class="login-password-wrap">
                                <input id="admin-password" name="password" type="password" autocomplete="current-password" maxlength="72" placeholder="Your password" required>
                                <button class="login-password-toggle" type="button" aria-controls="admin-password" aria-label="Show password" aria-pressed="false" hidden>
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false">
                                        <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12Z"/>
                                        <circle cx="12" cy="12" r="3"/>
                                        <path class="login-eye-slash" d="m3 3 18 18"/>
                                    </svg>
                                </button>
                            </div>
                        </div>
                    </div>
                    <button class="button button-primary login-submit" type="submit">Sign in <span aria-hidden="true">&rarr;</span></button>
                    <% if (request.getAttribute("loginError") != null) { %>
                    <p class="login-feedback" id="login-feedback" role="alert"><%= Html.escape(request.getAttribute("loginError")) %></p>
                    <% } else if ("1".equals(request.getParameter("loggedOut"))) { %>
                    <p class="login-feedback" id="login-feedback" role="status">You have been signed out.</p>
                    <% } %>
                </form>
                <p class="login-access-note">For FSKM programme administrators.</p>
            </div>
        </section>
    </main>
    <footer class="login-footer"><span>&copy; <%= java.time.Year.now() %> UiTM Green Campus Initiative</span><span>CSC584 student project</span></footer>
</body>
</html>
