<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String currentPage = "gallery"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#fafcf8">
    <meta name="description" content="Eight moments of growth: young trees native to Malaysia and past student tree planting activities, with photo credits.">
    <title>Gallery | UiTM Green Campus</title>
    <link rel="icon" href="assets/images/leaf.svg" type="image/svg+xml">
    <link rel="stylesheet" href="assets/css/landing.css?v=25">
    <link rel="stylesheet" href="assets/css/pages.css?v=4">
    <script src="assets/js/landing.js?v=9" defer></script>
</head>
<body class="inner-page gallery-page">
<a class="skip-link" href="#main">Skip to content</a>
<div class="site-shell" id="home">
    <%@ include file="WEB-INF/includes/header.jspf" %>
    <main id="main">
        <section class="page-intro" aria-labelledby="page-title">
            <div class="page-intro-inner">
                <div class="page-intro-copy">
                    <nav class="breadcrumb" aria-label="Breadcrumb"><a href="<%= request.getContextPath() %>/">Home</a><span aria-hidden="true">/</span><span aria-current="page">Gallery</span></nav>
                    <p class="eyebrow">A FIELD NOTE IN PHOTOGRAPHS</p>
                    <h1 id="page-title">Room to <em>grow.</em></h1>
                    <p>Native beginnings. Shared effort. A glimpse of what care can grow.</p>
                    <a class="text-link" href="#native-gallery">Explore the collection <span aria-hidden="true">↓</span></a>
                </div>
                <div class="gallery-index"><strong>08</strong><p>Four native beginnings.<br>Four moments of student action.</p></div>
            </div>
        </section>
        <section class="gallery-collection" id="native-gallery" aria-labelledby="native-title">
            <div class="gallery-heading"><h2 id="native-title">Native beginnings.</h2><span>01 &mdash; 04</span></div>
            <div class="gallery-grid">
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/shorea-leprosula.jpg" aria-label="View full photograph: Meranti tembaga nursery"><img src="assets/images/gallery/shorea-leprosula.jpg" alt="Young Shorea leprosula trees growing in individual nursery bags" width="960" height="720" decoding="async"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">01</span>Meranti tembaga, ready to grow.</figcaption>
                </figure>
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/kerdas-sapling.jpg" aria-label="View full photograph: Kerdas sapling"><img src="assets/images/gallery/kerdas-sapling.jpg" alt="Young Archidendron bubalinum sapling with broad leaves and a slender trunk" width="960" height="1280" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">02</span>Kerdas sapling, taking root.</figcaption>
                </figure>
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/ketapang-seedlings.jpg" aria-label="View full photograph: Ketapang seedlings"><img src="assets/images/gallery/ketapang-seedlings.jpg" alt="A cluster of young Terminalia catappa trees with broad green leaves" width="960" height="720" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">03</span>Ketapang's first green leaves.</figcaption>
                </figure>
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/tetrameles-nudiflora-sapling.jpg" aria-label="View full photograph: Mengkundor sapling"><img src="assets/images/gallery/tetrameles-nudiflora-sapling.jpg" alt="Tetrameles nudiflora sapling with large leaves growing in a nursery bag" width="960" height="1280" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">04</span>Mengkundor sapling, reaching for light.</figcaption>
                </figure>
            </div>
        </section>
        <section class="gallery-collection" aria-labelledby="student-title">
            <div class="gallery-heading"><h2 id="student-title">Learning by doing.</h2><span>05 &mdash; 08</span></div>
            <p class="gallery-context">Past student planting in Oregon, USA &middot; 2018.</p>
            <div class="gallery-grid activity-gallery">
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/student-planting-1.jpg" aria-label="View full photograph: Students finding planting spots"><img src="assets/images/gallery/student-planting-1.jpg" alt="Students carrying shovels and seedlings across a planting site in Oregon" width="960" height="540" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">05</span>Finding a place for new roots.</figcaption>
                </figure>
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/student-planting-2.jpg" aria-label="View full photograph: Student planting team"><img src="assets/images/gallery/student-planting-2.jpg" alt="Three students kneeling around a newly planted Douglas fir seedling" width="960" height="540" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">06</span>Small teams. Shared purpose.</figcaption>
                </figure>
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/student-planting-3.jpg" aria-label="View full photograph: Firming soil around a seedling"><img src="assets/images/gallery/student-planting-3.jpg" alt="Students pressing soil gently around the base of a young tree" width="960" height="540" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">07</span>Care begins with our hands.</figcaption>
                </figure>
                <figure class="gallery-card">
                    <a class="gallery-photo" href="assets/images/gallery/student-planting-4.jpg" aria-label="View full photograph: Students working together outdoors"><img src="assets/images/gallery/student-planting-4.jpg" alt="Two students working with a shovel to plant a tree on a hillside" width="960" height="540" decoding="async" loading="lazy"></a>
                    <figcaption><span class="photo-number" aria-hidden="true">08</span>A greener future, planted together.</figcaption>
                </figure>
            </div>
        </section>
        <details class="photo-credits">
            <summary>Photo credits &amp; field notes</summary>
            <p>Reference photographs of native Malaysian trees and a past student green activity. Photos 05&ndash;08 show the Lower Umpqua Tree Plant in Oregon, not a UiTM event. Species shown are educational examples; planting choices depend on the site.</p>
            <ol>
                <li><a href="https://commons.wikimedia.org/wiki/File:Shorea_leprosula_seedlings_in_nursery.jpg">Meranti tembaga nursery</a> &mdash; Ishak yassir. Samboja, Indonesia. <a href="https://creativecommons.org/licenses/by-sa/3.0/">CC BY-SA 3.0</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:Sapling_bubalinum.jpg">Kerdas sapling</a> (<i>Archidendron bubalinum</i>) &mdash; Monarchatto. <a href="https://creativecommons.org/publicdomain/zero/1.0/">CC0 1.0</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:Starr-040423-0318-Terminalia_catappa-seedlings-Kipahulu_HNP-Maui_(39456317240).jpg">Ketapang seedlings</a> &mdash; Forest &amp; Kim Starr. Maui, Hawaii. <a href="https://creativecommons.org/licenses/by/3.0/us/">CC BY 3.0 US</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:AD_Tetrameles_nudiflora_Sapling_(1).jpg">Mengkundor sapling</a> (<i>Tetrameles nudiflora</i>) &mdash; Aparajita Datta. Seijosa, India. <a href="https://creativecommons.org/licenses/by-sa/4.0/">CC BY-SA 4.0</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:Students_plant_Doug_fir_seedlings_in_southwest_Oregon_(39451283050).jpg">Finding planting spots</a> &mdash; Megan Harper / BLM Oregon &amp; Washington. <a href="https://creativecommons.org/licenses/by/2.0/">CC BY 2.0</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:Students_plant_Doug_fir_seedlings_in_southwest_Oregon_(39451277920).jpg">Student planting team</a> &mdash; Megan Harper / BLM Oregon &amp; Washington. <a href="https://creativecommons.org/licenses/by/2.0/">CC BY 2.0</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:Students_plant_Doug_fir_seedlings_in_southwest_Oregon_(41216926392).jpg">Firming the soil</a> &mdash; Megan Harper / BLM Oregon &amp; Washington. <a href="https://creativecommons.org/licenses/by/2.0/">CC BY 2.0</a>.</li>
                <li><a href="https://commons.wikimedia.org/wiki/File:Students_plant_Doug_fir_seedlings_in_southwest_Oregon_(40546401244).jpg">Planting together</a> &mdash; Megan Harper / BLM Oregon &amp; Washington. <a href="https://creativecommons.org/licenses/by/2.0/">CC BY 2.0</a>.</li>
            </ol>
            <p>Images are resized and compressed for this site, with crops applied in the grid. Photo derivatives retain their listed licences. Select a photo to view its full frame.</p>
            <p>Native-range references: <a href="https://powo.science.kew.org/taxon/77298395-1">Meranti tembaga</a>, <a href="https://powo.science.kew.org/taxon/urn:lsid:ipni.org:names:475039-1">Kerdas</a>, <a href="https://www.mybis.gov.my/art/785">Ketapang</a>, <a href="https://www.mybis.gov.my/pb/4">Mengkundor</a>. Native range describes the species, not where each photograph was taken.</p>
        </details>
        <aside class="page-next"><div><p class="eyebrow">YOUR TURN TO GROW</p><h2>Be part of the next chapter.</h2></div><div class="page-next-actions"><a class="text-link" href="<%= request.getContextPath() %>/activities">Plan your planting day <span aria-hidden="true">↗</span></a><button class="button button-primary" type="button" data-register>Register as Volunteer</button></div></aside>
    </main>
    <%@ include file="WEB-INF/includes/footer.jspf" %>
</div>
<%@ include file="WEB-INF/includes/registration-dialog.jspf" %>
</body>
</html>
