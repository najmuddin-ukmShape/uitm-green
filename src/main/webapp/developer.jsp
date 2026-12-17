<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String currentPage = "developer"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#fafcf8">
    <meta name="description" content="Meet Mohamad Najmuddin Mustafa, the student developer behind the UiTM Green Campus CSC584 project.">
    <title>Meet the Developer | UiTM Green Campus</title>
    <link rel="icon" href="assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="assets/css/landing.css?v=23">
    <link rel="stylesheet" href="assets/css/pages.css?v=4">
    <link rel="stylesheet" href="assets/css/developer.css?v=5">
    <script src="assets/js/landing.js?v=9" defer></script>
</head>
<body class="inner-page developer-page">
<a class="skip-link" href="#main">Skip to content</a>
<div class="site-shell" id="home">
    <%@ include file="WEB-INF/includes/header.jspf" %>
    <main id="main">
        <section class="developer-hero" aria-labelledby="developer-name">
            <nav class="breadcrumb" aria-label="Breadcrumb"><a href="<%= request.getContextPath() %>/">Home</a><span aria-hidden="true">/</span><span aria-current="page">Meet the Developer</span></nav>
            <div class="developer-hero-grid">
                <div class="developer-intro">
                    <p class="eyebrow"><span class="developer-dot" aria-hidden="true"></span>THE PERSON BEHIND GREEN CAMPUS</p>
                    <p class="developer-greeting">Hello, I’m</p>
                    <h1 id="developer-name">Mohamad<br><em>Najmuddin</em><br>Mustafa.</h1>
                    <p class="developer-summary">A UiTM student bringing campus sustainability to the web. This is where my CSC584 project takes root.</p>
                    <div class="developer-actions"><a class="button button-primary" href="mailto:2024821904@student.uitm.edu.my">Get in touch <span aria-hidden="true">↗</span></a><a class="text-link" href="#about-project">About the project <span aria-hidden="true">↓</span></a></div>
                    <div class="developer-signature"><span>STUDENT DEVELOPER</span><span>Universiti Teknologi MARA</span></div>
                </div>
                <figure class="developer-portrait">
                    <div class="portrait-frame"><img src="assets/images/mohamad-najmuddin.jpg" alt="Mohamad Najmuddin Mustafa wearing a dark suit and red tie" width="1410" height="2048" fetchpriority="high" decoding="async"></div>
                    <figcaption><span><strong>Meet Najmuddin</strong><span>Code, community &amp; a greener campus.</span></span><span class="portrait-leaf" aria-hidden="true"><svg viewBox="0 0 40 40" fill="none"><path d="M31 8C15 6 7 12 9 24c2 11 19 12 22 0 1-5 0-11 0-16Z"/><path d="m14 17 12 13m-7-8 1-8m4 13 7-1"/></svg></span></figcaption>
                </figure>
            </div>
        </section>
        <section class="developer-profile" id="developer-profile" aria-labelledby="profile-title">
            <div class="developer-section-heading"><div><p class="eyebrow">A LITTLE ABOUT ME</p><h2 id="profile-title">The details behind the name.</h2></div><p class="profile-introduction">My academic home and a direct way<br>to get in touch.</p></div>
            <div class="developer-profile-grid">
                <div class="developer-details">
                    <div class="profile-card-heading"><h3>Academic details</h3></div>
                    <dl class="developer-facts">
                        <div class="profile-stat"><dt>Student ID</dt><dd>2024821904</dd></div>
                        <div class="profile-stat"><dt>Program code</dt><dd>CDCS230</dd></div>
                        <div class="fact-wide profile-fact-row"><dt><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M4 20V7l8-3 8 3v13M2 20h20M9 20v-5h6v5M8 9h1m6 0h1m-8 3h1m6 0h1"/></svg>Faculty</dt><dd>Faculty of Computer and Mathematical Sciences</dd></div>
                        <div class="fact-wide profile-fact-row"><dt><svg aria-hidden="true" viewBox="0 0 24 24"><path d="m3 8 9-5 9 5H3Zm2 3v7m5-7v7m4-7v7m5-7v7M3 21h18"/></svg>University</dt><dd>Universiti Teknologi MARA</dd></div>
                    </dl>
                </div>
                <div class="developer-contact">
                    <p class="profile-kicker">LET’S CONNECT</p>
                    <h3>Let’s talk<br><em>Green Campus.</em></h3>
                    <p class="contact-introduction">Have a question about Green Campus?<br>Drop me a message or give me a call.</p>
                    <div class="developer-contact-links">
                        <a class="contact-action" href="mailto:2024821904@student.uitm.edu.my"><span class="contact-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="14" rx="3"/><path d="m4 7 8 6 8-6"/></svg></span><span class="contact-action-copy"><span class="contact-label">Student email</span><span class="contact-value">2024821904@student.uitm.edu.my</span></span><span class="contact-arrow" aria-hidden="true">↗</span></a>
                        <a class="contact-action" href="tel:+601131584080"><span class="contact-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="m7 3 3 5-3 3c2 3 3 4 6 6l3-3 5 3c0 3-2 4-4 4C10 21 3 14 3 7c0-2 1-4 4-4Z"/></svg></span><span class="contact-action-copy"><span class="contact-label">Contact number</span><span class="contact-value">011 3158 4080</span></span><span class="contact-arrow" aria-hidden="true">↗</span></a>
                    </div>
                </div>
            </div>
        </section>
        <section class="developer-project" id="about-project" aria-labelledby="project-title">
            <div class="developer-project-heading"><p class="eyebrow">THE PROJECT THAT CONNECTS US</p><h2 id="project-title">Built for learning.<br><em>Rooted in purpose.</em></h2><span class="project-course">CSC584 <span>Individual assignment</span></span></div>
            <div class="developer-project-copy"><p>Green Campus brings UiTM’s tree-planting initiative online, helping students understand its environmental impact and prepare for a day of community action.</p><p>From SDG awareness to planting guidelines, every page is part of the same idea: small actions can help create a greener campus.</p><ul class="project-technologies" aria-label="Public website technologies"><li>JSP</li><li>HTML</li><li>CSS</li><li>JavaScript</li></ul><a class="text-link" href="<%= request.getContextPath() %>/sdg">Discover the initiative <span aria-hidden="true">↗</span></a></div>
        </section>
        <aside class="developer-endnote"><span>One project. A shared purpose.</span><a class="text-link" href="<%= request.getContextPath() %>/activities">Find your part in it <span aria-hidden="true">↗</span></a></aside>
    </main>
    <%@ include file="WEB-INF/includes/footer.jspf" %>
</div>
<%@ include file="WEB-INF/includes/registration-dialog.jspf" %>
</body>
</html>
