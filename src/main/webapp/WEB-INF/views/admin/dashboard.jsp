<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.time.ZoneId,java.time.format.DateTimeFormatter,my.edu.uitm.greencampus.model.Volunteer,my.edu.uitm.greencampus.web.Html" %>
<%
    List<Volunteer> volunteers = (List<Volunteer>) request.getAttribute("volunteers");
    DateTimeFormatter time = DateTimeFormatter.ofPattern("dd MMM yyyy, h:mm a", java.util.Locale.ENGLISH).withZone(ZoneId.of("Asia/Kuala_Lumpur"));
    long programs = volunteers.stream().map(Volunteer::programCode).distinct().count();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex, nofollow">
    <title>Volunteer Dashboard | UiTM Green Campus</title>
    <link rel="icon" href="<%= request.getContextPath() %>/assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/vendor/datatables/dataTables.dataTables.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/landing.css?v=25">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/dashboard.css?v=7">
    <script src="<%= request.getContextPath() %>/assets/vendor/jquery/jquery-3.7.1.min.js" defer></script>
    <script src="<%= request.getContextPath() %>/assets/vendor/datatables/dataTables.min.js" defer></script>
    <script src="<%= request.getContextPath() %>/assets/js/dashboard.js?v=4" defer></script>
    <script src="<%= request.getContextPath() %>/assets/js/admin-motion.js?v=1" defer></script>
</head>
<body class="dashboard-page">
<a class="skip-link" href="#dashboard-main">Skip to volunteers</a>
<header class="dashboard-header">
    <a class="brand" href="<%= request.getContextPath() %>/" aria-label="UiTM Green Campus home">
        <span class="brand-mark"><svg viewBox="0 0 40 40" aria-hidden="true"><path d="M32 7C12 4 5 13 8 25c3 12 23 13 25-1 1-6 0-12-1-17Z"/><path d="m14 17 12 13M19 22l1-8M24 27l7-1"/></svg></span>
        <span>Green Campus<small>UNIVERSITI TEKNOLOGI MARA</small></span>
    </a>
    <div class="dashboard-account"><span>Signed in as <strong><%= Html.escape(session.getAttribute("adminUsername")) %></strong></span>
        <form action="<%= request.getContextPath() %>/logout" method="post"><input type="hidden" name="csrfToken" value="${csrfToken}"><button class="button button-outline" type="submit">Sign out <span aria-hidden="true">&rarr;</span></button></form>
    </div>
</header>
<main class="dashboard-main" id="dashboard-main">
    <section class="dashboard-intro" aria-labelledby="dashboard-title">
        <div><p class="eyebrow">ORGANISER WORKSPACE <span aria-hidden="true">/</span> OVERVIEW</p><h1 id="dashboard-title">Growing <em>together.</em></h1><p>A little organisation. A greener campus.</p></div>
        <a class="text-link" href="<%= request.getContextPath() %>/">View public website <span aria-hidden="true">&nearr;</span></a>
    </section>
    <section class="dashboard-stats" aria-label="Registration overview">
        <article class="metric-card">
            <div class="stat-heading"><span class="stat-label">Registered volunteers</span><span class="stat-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3"/><path d="M3 20v-2a6 6 0 0 1 12 0v2M16 5a3 3 0 0 1 0 6m2 3a5 5 0 0 1 3 4v2"/></svg></span></div>
            <strong class="stat-value"><%= volunteers.size() %></strong>
            <p class="stat-caption"><span class="stat-dot" aria-hidden="true"></span><%= volunteers.isEmpty() ? "Waiting for the first sign-up" : "Part of our planting community" %></p>
        </article>
        <article class="metric-card">
            <div class="stat-heading"><span class="stat-label">Programs represented</span><span class="stat-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="m3 8 9-5 9 5-9 5-9-5Zm4 3v6c3 3 7 3 10 0v-6m4-3v9"/></svg></span></div>
            <strong class="stat-value"><%= programs %></strong>
            <p class="stat-caption">Different courses. One shared purpose.</p>
        </article>
        <article class="event-stat">
            <div class="stat-heading"><span class="stat-label">Next planting day</span><span class="schedule-badge">Demo schedule</span></div>
            <div class="event-details"><time class="event-calendar" datetime="2027-01-16"><span>JAN</span><strong>16</strong></time><div><h2>Small actions.<br>Lasting roots.</h2><p>Saturday, 16 January 2027</p></div></div>
            <p class="event-location"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M19 10c0 5-7 11-7 11S5 15 5 10a7 7 0 1 1 14 0Z"/><circle cx="12" cy="10" r="2"/></svg>Amphitheatre, UiTM Shah Alam</p>
        </article>
    </section>
    <section class="volunteer-panel" aria-labelledby="volunteer-title">
        <div class="volunteer-heading"><div><div class="register-title"><h2 id="volunteer-title">Volunteer register</h2><span class="register-count"><%= volunteers.size() %><span class="sr-only"> registrations</span></span></div><p>Everyone joining the next chapter of a greener campus.</p></div><span class="dashboard-time-note"><span aria-hidden="true">MYT</span> Kuala Lumpur time</span></div>
        <div class="dashboard-filters" id="dashboard-filters" hidden>
            <label for="filter-program">Program<select id="filter-program"><option value="">All programs</option></select></label>
            <label for="filter-shirt">T-shirt size<select id="filter-shirt"><option value="">All sizes</option></select></label>
            <button type="button" class="text-link" id="clear-filters"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 10a8 8 0 1 1 1 8M4 4v6h6"/></svg>Reset filters</button>
            <p><kbd>Shift</kbd> + click a heading to sort multiple columns</p>
        </div>
        <div class="table-container">
            <table id="volunteers-table" class="display">
                <caption class="sr-only">Registered volunteers and their contact details</caption>
                <thead><tr><th>Student ID</th><th>Full name</th><th>Program</th><th>Student email</th><th>Contact number</th><th>T-shirt</th><th>Registered (MYT)</th></tr></thead>
                <tbody>
                <% for (Volunteer volunteer : volunteers) { %>
                    <tr>
                        <td><%= Html.escape(volunteer.studentId()) %></td>
                        <td class="volunteer-name"><%= Html.escape(volunteer.fullName()) %></td>
                        <td><%= Html.escape(volunteer.programCode()) %></td>
                        <td><%= Html.escape(volunteer.email()) %></td>
                        <td><%= Html.escape(volunteer.phone()) %></td>
                        <td><span class="shirt-tag"><%= Html.escape(volunteer.shirtSize()) %></span></td>
                        <td data-order="<%= volunteer.registeredAt().toEpochMilli() %>"><%= time.format(volunteer.registeredAt()) %></td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <noscript><p class="dashboard-fallback">JavaScript is needed for search, filters and pagination. All registrations are listed above.</p></noscript>
    </section>
</main>
<footer class="dashboard-footer"><span>&copy; <%= java.time.Year.now() %> UiTM Green Campus Initiative</span><span>Student details &middot; Organiser access only</span></footer>
</body>
</html>
