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
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/landing.css?v=23">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/vendor/datatables/dataTables.dataTables.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/dashboard.css?v=1">
    <script src="<%= request.getContextPath() %>/assets/vendor/jquery/jquery-3.7.1.min.js" defer></script>
    <script src="<%= request.getContextPath() %>/assets/vendor/datatables/dataTables.min.js" defer></script>
    <script src="<%= request.getContextPath() %>/assets/js/dashboard.js?v=1" defer></script>
</head>
<body class="dashboard-page">
<a class="skip-link" href="#dashboard-main">Skip to volunteers</a>
<header class="dashboard-header">
    <a class="brand" href="<%= request.getContextPath() %>/"><span>Green Campus<small>FSKM / ORGANISER PORTAL</small></span></a>
    <div class="dashboard-account"><span>Signed in as <strong><%= Html.escape(session.getAttribute("adminUsername")) %></strong></span>
        <form action="<%= request.getContextPath() %>/logout" method="post"><input type="hidden" name="csrfToken" value="${csrfToken}"><button class="button button-outline" type="submit">Sign out <span aria-hidden="true">&rarr;</span></button></form>
    </div>
</header>
<main class="dashboard-main" id="dashboard-main">
    <section class="dashboard-intro" aria-labelledby="dashboard-title">
        <div><p class="eyebrow">THE PEOPLE BEHIND THE PLANTING</p><h1 id="dashboard-title">Growing <em>together.</em></h1><p>Your volunteer register for the UiTM Green Campus programme.</p></div>
        <a class="text-link" href="<%= request.getContextPath() %>/">View public website <span aria-hidden="true">&nearr;</span></a>
    </section>
    <section class="dashboard-stats" aria-label="Registration overview">
        <article><span class="stat-label">REGISTERED VOLUNTEERS</span><strong><%= volunteers.size() %></strong><span>Ready to make a difference</span></article>
        <article><span class="stat-label">PROGRAMS REPRESENTED</span><strong><%= programs %></strong><span>A shared campus effort</span></article>
        <article class="event-stat"><span class="stat-label">NEXT SHARED ACTION</span><strong>16 January 2027</strong><span>Amphitheatre, UiTM Shah Alam &middot; Demo schedule</span></article>
    </section>
    <section class="volunteer-panel" aria-labelledby="volunteer-title">
        <div class="volunteer-heading"><div><p class="eyebrow">THE REGISTER</p><h2 id="volunteer-title">Our volunteers.</h2></div><span class="dashboard-time-note">Registration times shown in MYT</span></div>
        <div class="dashboard-filters" id="dashboard-filters" hidden>
            <label for="filter-program">Program<select id="filter-program"><option value="">All programs</option></select></label>
            <label for="filter-shirt">T-shirt size<select id="filter-shirt"><option value="">All sizes</option></select></label>
            <button type="button" class="text-link" id="clear-filters">Clear filters</button>
            <p>Tip: hold Shift to sort by more than one column.</p>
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
