<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String currentPage = "home"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#fafcf8">
    <meta name="description" content="Small actions, a greener campus. Discover the UiTM Green Campus Initiative and its tree planting volunteer programme at UiTM Shah Alam.">
    <title>UiTM Green Campus | Small actions. A greener campus.</title>
    <link rel="icon" href="assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="assets/css/landing.css?v=18">
    <script src="assets/js/landing.js?v=6" defer></script>
</head>
<body>
<a class="skip-link" href="#main">Skip to content</a>
<div class="site-shell" id="home">
<%@ include file="WEB-INF/includes/header.jspf" %>
    <main id="main">
        <section class="hero" aria-labelledby="hero-title">
            <img class="hero-art" src="assets/images/green-campus-island.png" alt="An imagined floating tropical garden with trees, saplings, a waterfall and an amphitheatre" width="1536" height="1024" fetchpriority="high">
            <div class="hero-copy">
                <p class="eyebrow"><span class="status-dot"></span> ROOTED IN COMMUNITY. GROWING FOR TOMORROW.</p>
                <h1 id="hero-title">Small actions.<br><span>A greener<br>campus.</span></h1>
                <p class="hero-description">A little time. A little soil. A lasting difference.<br>Let’s plant the future of UiTM, together.</p>
                <div class="hero-actions">
                    <button class="button button-primary" type="button" data-register>Register as Volunteer <span aria-hidden="true">↗</span></button>
                    <a class="text-link" href="#initiative">Explore the initiative <span aria-hidden="true">↓</span></a>
                </div>
                <div class="hero-location"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20 10c0 6-8 11-8 11S4 16 4 10a8 8 0 1 1 16 0Z"/><circle cx="12" cy="10" r="2.5"/></svg> Amphitheatre, UiTM Shah Alam <span class="location-divider">/</span> Open to UiTM students</div>
            </div>
            <span class="art-caption">A greener tomorrow, imagined · Concept artwork</span>
        </section>
        <section class="impact-preview" id="impact" aria-label="Our purpose">
            <a class="purpose-card card-land" href="sdg.jsp#life-on-land"><span class="card-art art-tree" aria-hidden="true"></span><span class="card-heading">Life on Land <span class="card-arrow" aria-hidden="true">↗</span></span><span class="card-description">More native trees. More room for life.</span><span class="card-tag">SDG 15</span></a>
            <a class="purpose-card card-climate" href="sdg.jsp#climate-action"><span class="card-art art-water" aria-hidden="true"></span><span class="card-heading">Climate Action <span class="card-arrow" aria-hidden="true">↗</span></span><span class="card-description">A cooler campus starts with us.</span><span class="card-tag">SDG 13</span></a>
            <a class="purpose-card card-community" href="activities.jsp"><span class="card-art art-community" aria-hidden="true"></span><span class="card-heading">Grow Together <span class="card-arrow" aria-hidden="true">↗</span></span><span class="card-description">Turn a shared purpose into real roots.</span><span class="card-tag">THE UiTM COMMUNITY</span></a>
        </section>
        <div class="organizer-strip">
            <span class="organizer-mark" aria-hidden="true"><svg viewBox="0 0 32 32"><path d="m4 12 12-7 12 7H4Zm3 3v10m6-10v10m6-10v10m6-10v10M4 28h24M3 25h26"/></svg></span>
            <div class="organizer-name"><span>AN INITIATIVE BY</span><strong>Faculty of Computer and Mathematical Sciences <span class="faculty-short">(FSKM)</span></strong></div>
            <span class="organizer-campus"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20 10c0 6-8 11-8 11S4 16 4 10a8 8 0 1 1 16 0Z"/><circle cx="12" cy="10" r="2.5"/></svg> UiTM Shah Alam</span>
        </div>
        <section class="initiative section-pad" id="initiative" aria-labelledby="initiative-title">
            <div class="initiative-inner">
                <div class="initiative-intro">
                    <p class="eyebrow">OUR CAMPUS. OUR RESPONSIBILITY.</p>
                    <h2 id="initiative-title">Let’s leave something<br><em>good growing.</em></h2>
                    <p>The UiTM Green Campus Initiative brings students together to plant trees, care for our campus and build something that lasts beyond a single day.</p>
                    <p>From preparing the soil to caring for a new sapling, every pair of hands helps create a greener place to learn, meet and belong.</p>
                    <ul class="initiative-principles">
                        <li><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 21V10m0 6C5 16 3 12 3 6c6 0 10 4 9 10Zm0-5c0-6 4-9 10-9 0 6-4 10-10 9Z"/></svg>Hands-on learning</li>
                        <li><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="8" r="3"/><path d="M3 20v-2a6 6 0 0 1 12 0v2m0-15a3 3 0 0 1 0 6m3 3a5 5 0 0 1 3 4v2"/></svg>Community-led care</li>
                    </ul>
                    <a class="text-link initiative-link" href="activities.jsp">See what the day looks like <span aria-hidden="true">↗</span></a>
                </div>
                <article class="venue-panel" aria-labelledby="venue-title">
                    <figure class="venue-visual">
                        <svg viewBox="0 0 600 270" fill="none" aria-hidden="true">
                            <defs><linearGradient id="venue-sky" x1="300" y1="0" x2="300" y2="270" gradientUnits="userSpaceOnUse"><stop stop-color="#e5edd6"/><stop offset="1" stop-color="#f4f7eb"/></linearGradient></defs>
                            <path fill="url(#venue-sky)" d="M0 0h600v270H0z"/>
                            <circle cx="465" cy="59" r="28" fill="#f9fae9"/>
                            <path d="M0 160c85-36 135-31 216-7s158-48 242-28 105 19 142 5v140H0Z" fill="#dce7cc"/>
                            <path d="M0 206c98-53 161-15 238-25s161-42 362 18v71H0Z" fill="#eaf0de"/>
                            <ellipse cx="302" cy="217" rx="221" ry="34" fill="#cad9b5" opacity=".55"/>
                            <g stroke="#81976b" stroke-width="1.2">
                                <path d="M131 171v17c0 38 76 69 169 69s169-31 169-69v-17" fill="#b8cba1"/>
                                <ellipse cx="300" cy="171" rx="169" ry="67" fill="#e6edd8"/>
                                <ellipse cx="300" cy="174" rx="143" ry="54" fill="#c8d8b5"/>
                                <ellipse cx="300" cy="169" rx="143" ry="54" fill="#e9efde"/>
                                <ellipse cx="300" cy="174" rx="116" ry="41" fill="#c8d8b5"/>
                                <ellipse cx="300" cy="169" rx="116" ry="41" fill="#edf2e3"/>
                                <ellipse cx="300" cy="173" rx="89" ry="28" fill="#cadab9"/>
                                <ellipse cx="300" cy="170" rx="89" ry="28" fill="#f5f7ed"/>
                                <path d="m279 198-15 57m57-57 15 57M144 150l77 13m235-13-77 13M227 111l35 34m111-34-35 34"/>
                            </g>
                            <path d="m284 200-13 70h58l-13-70" fill="#f4f6e9"/>
                            <path d="M282 212h36m-39 13h42m-45 14h48m-50 14h52" stroke="#a5b78f" stroke-width="1.2"/>
                            <g stroke="#668356" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M91 180v-55m0 27-19-19m19 8 18-18"/>
                                <path d="M90 67c-21 0-26 17-24 28-23 15-13 43 11 43 12 12 33 7 39-6 24-5 27-31 7-43 0-16-15-26-33-22Z" fill="#b5cba0"/>
                                <path d="M90 137v-35m0 19-14-13m14 7 13-14"/>
                                <path d="M508 197v-43m0 17-13-13"/>
                                <path d="M509 105c-17-2-27 12-24 24-18 10-14 31 5 34 10 10 30 8 37-6 17-5 21-24 4-34-1-10-9-17-22-18Z" fill="#c2d4b0"/>
                                <path d="M508 163v-32m0 15 13-12"/>
                            </g>
                            <g stroke="#96ae7c" stroke-width="1.3" stroke-linecap="round"><path d="m54 203-2-7m6 7 4-5m470 23 2-8m3 9 5-5M110 228l3-7m4 8 5-4"/></g>
                        </svg>
                        <figcaption>CONCEPT ILLUSTRATION · VENUE PHOTO TO FOLLOW</figcaption>
                    </figure>
                    <div class="venue-content">
                        <span class="venue-label"><svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M20 10c0 6-8 11-8 11S4 16 4 10a8 8 0 1 1 16 0Z"/><circle cx="12" cy="10" r="2.5"/></svg> OUR CAMPUS MEETING PLACE</span>
                        <h3 id="venue-title">The Amphitheatre</h3>
                        <p class="venue-address">UiTM Shah Alam, Selangor</p>
                        <p>A shared starting point for our safety briefing, planting teams and group photo. A place to connect campus life with hands-on care for nature.</p>
                        <a class="venue-map" href="https://www.google.com/maps/search/?api=1&amp;query=Amphitheatre%20UiTM%20Shah%20Alam" target="_blank" rel="noopener noreferrer">Find on Google Maps <span aria-hidden="true">↗</span><span class="sr-only"> (opens in a new tab)</span></a>
                    </div>
                </article>
            </div>
        </section>
        <section class="home-event-preview section-pad" id="event" aria-labelledby="home-event-title">
            <div class="home-event-copy">
                <p class="eyebrow">THE NEXT SHARED ACTION</p>
                <h2 id="home-event-title">Tree planting,<br><em>together.</em></h2>
                <p>A hands-on volunteer day at the Amphitheatre. Bring your curiosity; we will guide you from briefing to first watering.</p>
                <a class="button button-outline" href="activities.jsp">View the event guide <span aria-hidden="true">↗</span></a>
            </div>
            <article class="home-event-card" aria-labelledby="home-programme-title">
                <div class="home-event-card-head">
                    <div class="home-event-card-label"><span>YOUR CAMPUS. YOUR IMPACT.</span><span class="home-event-status">Upcoming programme</span></div>
                    <div class="home-event-programme">
                        <span class="home-event-symbol"><svg viewBox="0 0 48 48" fill="none" aria-hidden="true"><path d="M24 39V20m0 10C13 30 8 23 9 14c10 0 16 6 15 16Zm0-8C24 12 30 7 40 7c1 10-5 17-16 15ZM14 40h20"/><path d="m15 21 9 9m9-16-9 8"/></svg></span>
                        <h3 id="home-programme-title">Tree Planting<span>Volunteer Program</span></h3>
                    </div>
                </div>
                <dl class="home-event-facts">
                    <div><dt><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="5" width="16" height="16" rx="3"/><path d="M8 3v4m8-4v4M4 11h16m-12 4h3"/></svg>DATE</dt><dd>To be announced</dd></div>
                    <div><dt><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>TIME</dt><dd>To be announced</dd></div>
                </dl>
                <div class="home-event-location">
                    <span class="home-event-location-icon"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M20 10c0 6-8 11-8 11S4 16 4 10a8 8 0 1 1 16 0Z"/><circle cx="12" cy="10" r="2.5"/></svg></span>
                    <div><span class="home-event-location-label">MEET US HERE</span><p>Amphitheatre<small>UiTM Shah Alam</small></p></div>
                    <a href="https://www.google.com/maps/search/?api=1&amp;query=Amphitheatre%20UiTM%20Shah%20Alam" target="_blank" rel="noopener noreferrer" aria-label="Find Amphitheatre, UiTM Shah Alam on Google Maps (opens in a new tab)"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 18 18 6M6 6h12v12"/></svg></a>
                </div>
            </article>
        </section>
<%@ include file="WEB-INF/includes/join-banner.jspf" %>
    </main>
<%@ include file="WEB-INF/includes/footer.jspf" %>
</div>
<%@ include file="WEB-INF/includes/registration-dialog.jspf" %>
</body>
</html>
