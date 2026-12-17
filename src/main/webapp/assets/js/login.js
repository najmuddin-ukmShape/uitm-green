(() => {
    'use strict';
    const form = document.getElementById('admin-login-form');
    const username = form.elements.username;
    const password = form.elements.password;
    const toggle = form.querySelector('.login-password-toggle');

    toggle.addEventListener('click', () => {
        const show = password.type === 'password';
        password.type = show ? 'text' : 'password';
        toggle.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
        toggle.setAttribute('aria-pressed', String(show));
    });

    form.addEventListener('submit', event => {
        username.setCustomValidity(username.value.trim() ? '' : 'Enter your username.');
        if (!form.reportValidity()) { event.preventDefault(); return; }
        form.querySelector('[type="submit"]').disabled = true;
    });
    form.addEventListener('input', () => {
        username.setCustomValidity('');
    });

    toggle.hidden = false;
    window.addEventListener('pageshow', () => { form.querySelector('[type="submit"]').disabled = false; });
})();
