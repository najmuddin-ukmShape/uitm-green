(() => {
    'use strict';
    const menuToggle = document.querySelector('.menu-toggle');
    const navigation = document.querySelector('.main-nav');
    const closeMenu = () => {
        menuToggle.setAttribute('aria-expanded', 'false');
        menuToggle.setAttribute('aria-label', 'Open navigation');
        navigation.classList.remove('is-open');
    };
    menuToggle.addEventListener('click', () => {
        const isOpen = menuToggle.getAttribute('aria-expanded') !== 'true';
        menuToggle.setAttribute('aria-expanded', String(isOpen));
        menuToggle.setAttribute('aria-label', isOpen ? 'Close navigation' : 'Open navigation');
        navigation.classList.toggle('is-open', isOpen);
    });
    navigation.querySelectorAll('a').forEach(link => link.addEventListener('click', closeMenu));
    document.addEventListener('keydown', event => {
        if (event.key === 'Escape' && navigation.classList.contains('is-open')) { closeMenu(); menuToggle.focus(); }
    });
    document.addEventListener('click', event => { if (!event.target.closest('.site-header')) closeMenu(); });
    window.matchMedia('(min-width: 1101px)').addEventListener('change', closeMenu);

    const dialog = document.getElementById('registration-dialog');
    let registrationTrigger;
    document.querySelectorAll('[data-register]').forEach(button => {
        button.addEventListener('click', () => {
            registrationTrigger = button;
            closeMenu();
            dialog.showModal();
            document.body.classList.add('dialog-open');
        });
    });
    dialog.querySelector('.dialog-close').addEventListener('click', () => dialog.close());
    dialog.addEventListener('click', event => {
        const bounds = dialog.getBoundingClientRect();
        if (event.target === dialog && (event.clientX < bounds.left || event.clientX > bounds.right || event.clientY < bounds.top || event.clientY > bounds.bottom)) dialog.close();
    });
    dialog.addEventListener('close', () => {
        document.body.classList.remove('dialog-open');
        registrationTrigger?.focus();
    });
    const form = document.getElementById('volunteer-form');
    const feedback = document.getElementById('form-feedback');
    const phone = form.elements.phone;
    const validatePhone = () => {
        phone.setCustomValidity('');
        if (phone.validity.patternMismatch) {
            phone.setCustomValidity('Enter 9–15 digits. Use single spaces or hyphens only between digits, and + only at the start.');
        }
    };
    phone.addEventListener('input', validatePhone);
    phone.addEventListener('invalid', validatePhone);
    form.addEventListener('submit', async event => {
        event.preventDefault();
        if (form.getAttribute('aria-busy') === 'true') return;
        validatePhone();
        if (!phone.checkValidity()) { phone.reportValidity(); return; }
        const name = form.elements.fullName;
        if (!name.value.trim()) { name.setCustomValidity('Please enter your full name.'); name.reportValidity(); return; }
        if (!form.reportValidity()) return;
        const body = new URLSearchParams(new FormData(form));
        const controls = Array.from(form.elements);
        controls.forEach(control => { control.disabled = true; });
        form.setAttribute('aria-busy', 'true');
        feedback.dataset.state = 'pending';
        feedback.textContent = 'Saving your registration...';
        feedback.hidden = false;
        try {
            const response = await fetch(form.action, {
                method:'POST',
                credentials:'same-origin',
                headers:{ Accept:'application/json' },
                body
            });
            const result = await response.json();
            if (response.ok) form.reset();
            feedback.dataset.state = response.ok ? 'success' : 'error';
            feedback.textContent = result.message;
            feedback.hidden = false;
            Object.entries(result.errors || {}).forEach(([field, message]) => {
                form.elements.namedItem(field)?.setCustomValidity(message);
            });
        } catch (error) {
            feedback.dataset.state = 'error';
            feedback.textContent = 'Could not confirm your registration. Check your connection and try again; a saved registration will be detected as a duplicate.';
        } finally {
            controls.forEach(control => { control.disabled = false; });
            form.removeAttribute('aria-busy');
        }
    });
    form.addEventListener('input', event => { event.target.setCustomValidity?.(''); feedback.hidden = true; });
    form.addEventListener('reset', () => { Array.from(form.elements).forEach(control => control.setCustomValidity?.('')); feedback.hidden = true; });

    // Animate only visible content; the page stays readable without JavaScript.
    const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
    const root = document.documentElement;
    const activeAnimations = new Map();
    const revealed = new WeakSet();
    let entrancePlayed = false;
    const motionAllowed = () => !reducedMotion.matches;

    const enter = (element, delay = 0, image = false) => {
        if (!element || !motionAllowed() || element.contains(document.activeElement)) return;
        const animation = element.animate([
            { opacity:0, transform:image ? 'scale(1.025)' : 'translateY(22px)' },
            { opacity:1, transform:'none' }
        ], {
            duration:image ? 1400 : 800,
            delay,
            easing:'cubic-bezier(.22, 1, .36, 1)',
            fill:'backwards'
        });
        activeAnimations.set(animation, element);
        animation.onfinish = animation.oncancel = () => activeAnimations.delete(animation);
    };

    const revealTargets = document.querySelectorAll(
        '.purpose-card, .organizer-strip, .initiative-intro, .venue-panel, .venue-banner-layout, ' +
        '.section-heading, .sdg-detail, .benefits, .event-meta, .event-steps li, ' +
        '.bring-along, .join-banner, .site-footer, .page-intro, .gallery-card, ' +
        '.developer-intro, .developer-portrait, .developer-details, .developer-contact, .developer-project'
    );
    const revealObserver = new IntersectionObserver(entries => {
        entries.filter(entry => entry.isIntersecting).forEach((entry, index) => {
            revealed.add(entry.target);
            revealObserver.unobserve(entry.target);
            if (entry.target.matches('.venue-banner-layout')) {
                entry.target.querySelectorAll('.venue-banner-copy > *').forEach((element, index) => {
                    enter(element, index * 70);
                });
                enter(entry.target.nextElementSibling, 260);
                return;
            }
            enter(entry.target, Math.min(index, 3) * 100);
        });
    }, { threshold:0.12 });

    const syncMotion = () => {
        root.classList.toggle('motion-enabled', !reducedMotion.matches);
        if (!motionAllowed()) {
            revealObserver.disconnect();
            activeAnimations.forEach((element, animation) => animation.cancel());
            return;
        }
        revealTargets.forEach(element => {
            if (!revealed.has(element)) revealObserver.observe(element);
        });
        if (!entrancePlayed) {
            entrancePlayed = true;
            // Deep links should open their destination without replaying the hero.
            if (!location.hash || location.hash === '#home') {
                enter(document.querySelector('.site-header'));
                document.querySelectorAll('.hero-copy > *').forEach((element, index) => {
                    enter(element, 120 + index * 110);
                });
                enter(document.querySelector('.hero-art'), 100, true);
            }
        }
    };

    reducedMotion.addEventListener('change', syncMotion);
    // Keyboard navigation never has to wait for an entrance animation.
    document.addEventListener('focusin', event => {
        activeAnimations.forEach((element, animation) => {
            if (element.contains(event.target)) animation.cancel();
        });
    });
    const heroObserver = new IntersectionObserver(([entry]) => {
        root.classList.toggle('hero-out-of-view', !entry.isIntersecting);
    });
    const hero = document.querySelector('.hero');
    if (hero) heroObserver.observe(hero);
    const venueMedia = document.querySelector('.venue-banner-media');
    if (venueMedia) {
        // Keep the photo's zoom progress when scrolling away and back.
        const venueObserver = new IntersectionObserver(([entry]) => {
            const visible = entry.isIntersecting && entry.intersectionRatio >= 0.15;
            venueMedia.classList.toggle('venue-photo-visible', visible);
            if (visible) venueMedia.classList.add('venue-photo-started');
        }, { threshold:[0, 0.15] });
        venueObserver.observe(venueMedia);
    }
    document.addEventListener('visibilitychange', () => {
        root.classList.toggle('page-idle', document.hidden);
    });
    syncMotion();
})();
