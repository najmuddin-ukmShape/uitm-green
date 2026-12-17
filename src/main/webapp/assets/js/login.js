(() => {
    'use strict';
    const form = document.getElementById('admin-login-form');
    const username = form.elements.username;
    const password = form.elements.password;
    const toggle = form.querySelector('.login-password-toggle');
    const feedback = document.getElementById('login-feedback');

    toggle.addEventListener('click', () => {
        const show = password.type === 'password';
        password.type = show ? 'text' : 'password';
        toggle.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
        toggle.setAttribute('aria-pressed', String(show));
    });

    form.addEventListener('submit', event => {
        event.preventDefault();
        username.setCustomValidity(username.value.trim() ? '' : 'Enter your username.');
        if (!form.reportValidity()) return;
        feedback.textContent = 'Preview checked. Administrator authentication is not available yet; no details were sent or saved.';
        feedback.hidden = false;
    });
    form.addEventListener('input', () => {
        username.setCustomValidity('');
        feedback.hidden = true;
    });

    // Enable the preview only after its non-submitting handler is attached.
    toggle.hidden = false;
    form.querySelector('[type="submit"]').disabled = false;
})();
