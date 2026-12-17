<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String currentPage = "sdg"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#fafcf8">
    <meta name="description" content="Discover how native trees support SDG 15 and SDG 13, from restoring biodiversity to cooling UiTM's campus.">
    <title>SDG &amp; Awareness | UiTM Green Campus</title>
    <link rel="icon" href="assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="assets/css/landing.css?v=18">
    <link rel="stylesheet" href="assets/css/pages.css?v=4">
    <script src="assets/js/landing.js?v=6" defer></script>
</head>
<body class="inner-page awareness-page">
<a class="skip-link" href="#main">Skip to content</a>
<div class="site-shell" id="home">
    <%@ include file="WEB-INF/includes/header.jspf" %>
    <main id="main">
        <section class="page-intro" aria-labelledby="page-title">
            <div class="page-intro-inner">
                <div class="page-intro-copy">
                    <nav class="breadcrumb" aria-label="Breadcrumb"><a href="<%= request.getContextPath() %>/">Home</a><span aria-hidden="true">/</span><span aria-current="page">SDG &amp; Awareness</span></nav>
                    <p class="eyebrow">THE BIGGER PICTURE</p>
                    <h1 id="page-title">Small roots.<br><em>Wider impact.</em></h1>
                    <p>One tree connects our campus to something bigger. Discover the habitats we can restore and the climate we can help protect.</p>
                    <div class="awareness-tags" aria-label="Focus areas"><span><i aria-hidden="true"></i>Biodiversity</span><span><i aria-hidden="true"></i>Climate resilience</span></div>
                    <a class="text-link awareness-link" href="#sdg-title">Explore the goals <span aria-hidden="true">↓</span></a>
                </div>
                <div class="page-emblem" aria-hidden="true"><span class="emblem-label">LOCAL ACTION / GLOBAL GOALS</span><div class="emblem-stage"><span class="goal-badge goal-badge-land"><strong>15</strong><small>LIFE ON LAND</small></span><svg viewBox="0 0 240 200" fill="none"><circle cx="120" cy="100" r="82"/><ellipse cx="120" cy="100" rx="42" ry="82"/><path d="M38 100h164M49 60h142M49 140h142M120 182V75m0 39c-38 0-57-22-57-53 39 0 59 22 57 53Zm0-29c0-34 21-54 56-55 0 35-21 56-56 55Z"/></svg><span class="goal-badge goal-badge-climate"><strong>13</strong><small>CLIMATE ACTION</small></span></div><span class="emblem-caption">15 <i>+</i> 13</span><span class="emblem-note">Two global goals.<br>One local beginning.</span></div>
            </div>
        </section>
        <%@ include file="WEB-INF/includes/sdg-content.jspf" %>
        <aside class="page-next"><div><p class="eyebrow">FROM AWARENESS TO ACTION</p><h2>Make it a hands-on day.</h2></div><div class="page-next-actions"><a class="text-link" href="<%= request.getContextPath() %>/activities">Explore the event guide <span aria-hidden="true">↗</span></a><button class="button button-primary" type="button" data-register>Register as Volunteer</button></div></aside>
    </main>
    <%@ include file="WEB-INF/includes/footer.jspf" %>
</div>
<%@ include file="WEB-INF/includes/registration-dialog.jspf" %>
</body>
</html>
