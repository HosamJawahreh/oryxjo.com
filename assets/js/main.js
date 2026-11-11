(function () {
  'use strict';

  var root = document.documentElement;
  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  root.classList.add('js');

  /* Header shadow once the page scrolls */
  var header = document.getElementById('siteHeader');
  var onScroll = function () {
    header.classList.toggle('is-scrolled', window.scrollY > 8);
  };
  onScroll();
  window.addEventListener('scroll', onScroll, { passive: true });

  /* Highlight the nav link of the section in view */
  var navLinks = Array.prototype.slice.call(document.querySelectorAll('.main-nav__link'));
  var sections = navLinks
    .map(function (link) { return document.querySelector(link.getAttribute('href')); })
    .filter(Boolean);

  if ('IntersectionObserver' in window && sections.length) {
    var spy = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) return;
        navLinks.forEach(function (link) {
          link.classList.toggle('is-active', link.getAttribute('href') === '#' + entry.target.id);
        });
      });
    }, { rootMargin: '-45% 0px -50% 0px' });
    sections.forEach(function (section) { spy.observe(section); });
  }

  /* Reveal on scroll + count-up for the stats */
  var revealItems = document.querySelectorAll('[data-reveal]');
  var counters = document.querySelectorAll('[data-count]');

  var countUp = function (el) {
    var target = parseInt(el.getAttribute('data-count'), 10);
    var suffix = el.getAttribute('data-suffix') || '';
    var duration = 1400;
    var start = null;
    var step = function (ts) {
      if (!start) start = ts;
      var p = Math.min((ts - start) / duration, 1);
      var eased = 1 - Math.pow(1 - p, 3);
      el.textContent = Math.round(target * eased) + suffix;
      if (p < 1) requestAnimationFrame(step);
    };
    requestAnimationFrame(step);
  };

  if (reduceMotion || !('IntersectionObserver' in window)) {
    Array.prototype.forEach.call(revealItems, function (el) { el.classList.add('is-visible'); });
  } else {
    var revealer = new IntersectionObserver(function (entries, obs) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) return;
        entry.target.classList.add('is-visible');
        entry.target.querySelectorAll('[data-count]').forEach(countUp);
        obs.unobserve(entry.target);
      });
    }, { threshold: 0.15, rootMargin: '0px 0px -40px 0px' });
    Array.prototype.forEach.call(revealItems, function (el) { revealer.observe(el); });
    Array.prototype.forEach.call(counters, function (el) {
      el.textContent = '0' + (el.getAttribute('data-suffix') || '');
    });
  }

  /* Contact form: client-side validation + AJAX submit (falls back to a normal POST without JS) */
  var form = document.getElementById('contactForm');
  if (!form) return;

  var alertBox = form.querySelector('.contact-form__alert');

  var showAlert = function (type, message) {
    alertBox.className = 'contact-form__alert alert alert-' + type;
    alertBox.textContent = message;
  };

  var validateField = function (field) {
    var value = field.value.trim();
    var valid = true;
    if (field.required && !value) valid = false;
    if (valid && value && field.type === 'email') valid = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(value);
    if (valid && value && field.pattern) valid = new RegExp('^(?:' + field.pattern + ')$').test(value);
    field.classList.toggle('is-invalid', !valid);
    return valid;
  };

  var fields = form.querySelectorAll('.form-control');
  Array.prototype.forEach.call(fields, function (field) {
    field.addEventListener('blur', function () { if (field.value) validateField(field); });
    field.addEventListener('input', function () {
      if (field.classList.contains('is-invalid')) validateField(field);
    });
  });

  form.addEventListener('submit', function (event) {
    event.preventDefault();

    var allValid = true;
    Array.prototype.forEach.call(fields, function (field) {
      if (!validateField(field)) allValid = false;
    });
    if (!allValid) {
      showAlert('danger', 'Please complete the highlighted fields.');
      var firstInvalid = form.querySelector('.is-invalid');
      if (firstInvalid) firstInvalid.focus();
      return;
    }

    form.classList.add('is-sending');
    alertBox.className = 'contact-form__alert d-none';

    fetch(form.action, {
      method: 'POST',
      body: new FormData(form),
      headers: { 'X-Requested-With': 'XMLHttpRequest', 'Accept': 'application/json' },
      credentials: 'same-origin'
    })
      .then(function (res) {
        return res.json().catch(function () { return { ok: false }; }).then(function (data) {
          return { status: res.status, data: data };
        });
      })
      .then(function (result) {
        if (result.data.ok) {
          form.reset();
          showAlert('success', result.data.message || 'Thank you! Your inquiry has been sent.');
        } else {
          var errors = result.data.errors || {};
          Object.keys(errors).forEach(function (name) {
            var field = form.querySelector('[name="' + name + '"]');
            if (field) field.classList.add('is-invalid');
          });
          showAlert('danger', result.data.message || 'Something went wrong. Please try again.');
        }
      })
      .catch(function () {
        showAlert('danger', 'Network error — please check your connection and try again.');
      })
      .finally(function () {
        form.classList.remove('is-sending');
      });
  });
})();
