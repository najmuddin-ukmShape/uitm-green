<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String currentPage = "activities"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#fafcf8">
    <meta name="description" content="Plan your UiTM tree planting day: check in, prepare the soil, plant and tag your sapling, then water and celebrate. Know what to bring.">
    <title>Activities &amp; Guidelines | UiTM Green Campus</title>
    <link rel="icon" href="assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="assets/css/landing.css?v=18">
    <link rel="stylesheet" href="assets/css/pages.css?v=4">
    <script src="assets/js/landing.js?v=6" defer></script>
</head>
<body class="inner-page activities-page">
<a class="skip-link" href="#main">Skip to content</a>
<div class="site-shell" id="home">
    <%@ include file="WEB-INF/includes/header.jspf" %>
    <main id="main">
        <section class="page-intro" aria-labelledby="page-title">
            <div class="page-intro-inner">
                <div class="page-intro-copy">
                    <nav class="breadcrumb" aria-label="Breadcrumb"><a href="<%= request.getContextPath() %>/">Home</a><span aria-hidden="true">/</span><span aria-current="page">Activities &amp; Guidelines</span></nav>
                    <p class="eyebrow">A LITTLE PREPARATION. A LASTING DIFFERENCE.</p>
                    <h1 id="page-title">Good days start<br><em>with a plan.</em></h1>
                    <p>Your guide to a day outdoors, from the first hello to the final group photo. Bring your essentials. We will grow together.</p>
                    <div class="page-intro-links"><a class="text-link" href="#event">Your four steps <span aria-hidden="true">↓</span></a><a class="text-link" href="#packing-title">What to bring <span aria-hidden="true">↓</span></a></div>
                </div>
                <div class="page-emblem" aria-hidden="true"><span class="emblem-label">ARRIVE / PREPARE / PLANT / CELEBRATE</span><svg viewBox="0 0 240 200" fill="none"><circle cx="120" cy="100" r="82"/><path d="M120 146V77m0 33c-30 0-45-19-45-45 31 0 47 19 45 45Zm0-25c0-27 17-44 45-44 0 28-17 45-45 44ZM51 154c41-15 97-15 138 0M62 169h116m-21-61-14 6-5 31 23 5 9-31-13-11Z"/><circle cx="155" cy="121" r="3"/><path d="M152 109c-5-13-20-17-32-12"/></svg><span class="emblem-caption">One day. Lasting roots.</span></div>
            </div>
        </section>
        <%@ include file="WEB-INF/includes/activities-content.jspf" %>
        <aside class="page-next"><div><p class="eyebrow">READY FOR YOUR DAY OUT?</p><h2>Come plant with us.</h2></div><div class="page-next-actions"><a class="text-link" href="<%= request.getContextPath() %>/gallery">Explore the gallery <span aria-hidden="true">↗</span></a><button class="button button-primary" type="button" data-register>Register as Volunteer</button></div></aside>
    </main>
    <%@ include file="WEB-INF/includes/footer.jspf" %>
</div>
<%@ include file="WEB-INF/includes/registration-dialog.jspf" %>
</body>
</html>
