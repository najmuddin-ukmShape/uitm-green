(() => {
    'use strict';
    const preference = window.matchMedia('(prefers-reduced-motion: reduce)');
    const active = new Map();
    const seen = new WeakSet();
    const targets = document.querySelectorAll(
        '.dashboard-intro > *, .dashboard-stats > article, .volunteer-panel, ' +
        '.login-context > :not(svg), .login-botanical, .login-form-inner'
    );

    const animate = (element, frames, options) => {
        if (!element || preference.matches || document.hidden || element.contains(document.activeElement)) return;
        active.get(element)?.cancel();
        const animation = element.animate(frames, { fill:'backwards', ...options });
        active.set(element, animation);
        const forget = () => { if (active.get(element) === animation) active.delete(element); };
        animation.onfinish = animation.oncancel = forget;
    };

    // Content remains visible without JS; each section reveals only once when in view.
    const observer = new IntersectionObserver(entries => {
        entries.filter(entry => entry.isIntersecting).forEach((entry, index) => {
            observer.unobserve(entry.target);
            seen.add(entry.target);
            const opacity = getComputedStyle(entry.target).opacity;
            animate(entry.target, [
                { opacity:0, transform:'translateY(16px)' },
                { opacity, transform:'none' }
            ], { duration:600, delay:Math.min(index, 4) * 65, easing:'cubic-bezier(.22, 1, .36, 1)' });
        });
    }, { threshold:0.1 });

    const sync = () => {
        observer.disconnect();
        if (preference.matches) {
            active.forEach(animation => animation.cancel());
            active.clear();
            return;
        }
        targets.forEach(element => { if (!seen.has(element)) observer.observe(element); });
    };
    preference.addEventListener('change', sync);
    document.addEventListener('visibilitychange', () => {
        active.forEach(animation => {
            if (document.hidden) animation.pause();
            else animation.play();
        });
    });
    document.addEventListener('focusin', event => {
        active.forEach((animation, element) => {
            if (element.contains(event.target)) animation.cancel();
        });
    });
    window.addEventListener('pagehide', () => {
        active.forEach(animation => animation.cancel());
        active.clear();
    });

    if (window.jQuery && document.getElementById('volunteers-table')) {
        window.jQuery('#volunteers-table').on('draw.dt', () => {
            // A short fade confirms updated results without moving rows or delaying search.
            animate(document.querySelector('#volunteers-table tbody'), [
                { opacity:0.65 }, { opacity:1 }
            ], { duration:180, easing:'ease-out' });
        });
    }
    sync();
})();
