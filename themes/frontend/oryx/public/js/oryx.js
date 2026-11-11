(function () {
  'use strict';

  var root = document.documentElement;
  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var revealItems = document.querySelectorAll('[data-reveal]');
  var counters = document.querySelectorAll('[data-count]');

  var showAllReveals = function () {
    Array.prototype.forEach.call(revealItems, function (el) {
      el.classList.add('is-visible');
    });
  };

  /* Safe progressive enhancement: only hide reveals after we know JS can restore them. */
  try {
    root.classList.add('js');
    root.classList.add('js-ready');
  } catch (e) {
    /* no-op */
  }

  /* ---------- Preloader ---------- */
  var preloader = document.getElementById('oryxPreloader');
  var preloaderHidden = false;
  var hidePreloader = function () {
    if (!preloader || preloaderHidden) return;
    preloaderHidden = true;
    preloader.classList.add('is-done');
    root.classList.add('is-loaded');
    window.setTimeout(function () {
      if (preloader && preloader.parentNode) {
        preloader.parentNode.removeChild(preloader);
      }
    }, 700);
  };

  var markReady = function () {
    hidePreloader();
    /* Guarantee content visibility even if observers fail later. */
    window.setTimeout(function () {
      Array.prototype.forEach.call(revealItems, function (el) {
        if (!el.classList.contains('is-visible')) {
          var rect = el.getBoundingClientRect();
          if (rect.top < window.innerHeight + 80) {
            el.classList.add('is-visible');
          }
        }
      });
    }, 50);
  };

  if (document.readyState === 'complete') {
    markReady();
  } else {
    window.addEventListener('load', markReady);
    /* Absolute safety net: never leave the site locked behind the loader. */
    window.setTimeout(markReady, 4000);
  }

  /* If the GIF fails, still show branding and continue. */
  var loaderImg = document.getElementById('oryxPreloaderGif');
  if (loaderImg) {
    loaderImg.addEventListener('error', function () {
      loaderImg.style.display = 'none';
      var fallback = document.getElementById('oryxPreloaderFallback');
      if (fallback) fallback.hidden = false;
      markReady();
    });
  }

  /* ---------- Header shadow ---------- */
  var header = document.getElementById('siteHeader');
  if (header) {
    var onScroll = function () {
      header.classList.toggle('is-scrolled', window.scrollY > 8);
    };
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
  }

  /* ---------- Nav spy (hash links only; never query path URLs) ---------- */
  try {
    var navLinks = Array.prototype.slice.call(document.querySelectorAll('.main-nav__link'));
    var sections = [];
    navLinks.forEach(function (link) {
      var href = link.getAttribute('href') || '';
      if (href.charAt(0) !== '#') return;
      var id = href.slice(1);
      if (!id) return;
      var el = document.getElementById(id);
      if (el) sections.push({ link: link, el: el });
    });

    if ('IntersectionObserver' in window && sections.length) {
      var spy = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          if (!entry.isIntersecting) return;
          sections.forEach(function (item) {
            item.link.classList.toggle('is-active', item.el === entry.target);
          });
        });
      }, { rootMargin: '-45% 0px -50% 0px' });
      sections.forEach(function (item) { spy.observe(item.el); });
    }
  } catch (err) {
    /* Nav spy is optional. */
  }

  /* ---------- Reveal on scroll + count-up ---------- */
  var countUp = function (el) {
    if (el.getAttribute('data-counted') === '1') return;
    el.setAttribute('data-counted', '1');
    var target = parseInt(el.getAttribute('data-count'), 10) || 0;
    var suffix = el.getAttribute('data-suffix') || '';
    var duration = 1200;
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

  try {
    if (reduceMotion || !('IntersectionObserver' in window)) {
      showAllReveals();
      Array.prototype.forEach.call(counters, function (el) {
        el.textContent = (el.getAttribute('data-count') || '0') + (el.getAttribute('data-suffix') || '');
      });
    } else {
      var revealer = new IntersectionObserver(function (entries, obs) {
        entries.forEach(function (entry) {
          if (!entry.isIntersecting) return;
          entry.target.classList.add('is-visible');
          entry.target.querySelectorAll('[data-count]').forEach(countUp);
          obs.unobserve(entry.target);
        });
      }, { threshold: 0.12, rootMargin: '0px 0px -8% 0px' });

      Array.prototype.forEach.call(revealItems, function (el) {
        revealer.observe(el);
      });

      Array.prototype.forEach.call(counters, function (el) {
        el.textContent = '0' + (el.getAttribute('data-suffix') || '');
      });

      /* Failsafe: after 3s force-show anything still hidden in/near viewport */
      window.setTimeout(function () {
        Array.prototype.forEach.call(revealItems, function (el) {
          if (!el.classList.contains('is-visible')) {
            el.classList.add('is-visible');
          }
        });
      }, 3000);
    }
  } catch (revealErr) {
    showAllReveals();
  }

  /* ---------- Contact form (progressive enhancement) ---------- */
  var form = document.getElementById('contactForm');
  if (!form) return;

  var alertBox = form.querySelector('.contact-form__alert');
  var showAlert = function (type, message) {
    if (!alertBox) return;
    alertBox.className = 'contact-form__alert alert alert-' + type;
    alertBox.hidden = false;
    alertBox.textContent = message;
  };

  var validateField = function (field) {
    var value = field.value.trim();
    var valid = true;
    if (field.required && !value) valid = false;
    if (valid && value && field.type === 'email') valid = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(value);
    if (valid && value && field.name === 'phone_number') valid = /^[0-9+()\-\s]{6,40}$/.test(value);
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
    /* Allow native POST if fetch is unavailable. */
    if (typeof fetch !== 'function') return;

    event.preventDefault();
    var allValid = true;
    Array.prototype.forEach.call(fields, function (field) {
      if (!validateField(field)) allValid = false;
    });
    if (!allValid) {
      showAlert('danger', form.getAttribute('data-invalid-msg') || 'Please complete the highlighted fields.');
      var firstInvalid = form.querySelector('.is-invalid');
      if (firstInvalid) firstInvalid.focus();
      return;
    }

    form.classList.add('is-sending');
    if (alertBox) {
      alertBox.className = 'contact-form__alert d-none';
      alertBox.hidden = true;
    }

    var token = document.querySelector('meta[name="csrf-token"]');
    fetch(form.action, {
      method: 'POST',
      body: new FormData(form),
      headers: {
        'X-Requested-With': 'XMLHttpRequest',
        'Accept': 'application/json',
        'X-CSRF-TOKEN': token ? token.getAttribute('content') : ''
      },
      credentials: 'same-origin'
    })
      .then(function (res) {
        return res.json().catch(function () { return { ok: false, message: 'Unexpected server response.' }; }).then(function (data) {
          return { status: res.status, ok: res.ok, data: data };
        });
      })
      .then(function (result) {
        if (result.data && (result.data.ok === true || result.status < 300)) {
          form.reset();
          showAlert('success', (result.data && result.data.message) || 'Thank you! Your inquiry has been sent.');
        } else {
          var errors = (result.data && result.data.errors) || {};
          Object.keys(errors).forEach(function (name) {
            var field = form.querySelector('[name="' + name + '"]');
            if (field) field.classList.add('is-invalid');
          });
          showAlert('danger', (result.data && result.data.message) || 'Something went wrong. Please try again.');
        }
      })
      .catch(function () {
        /* Network/JSON failure: fall back to classic submit so the lead is not lost. */
        form.submit();
      })
      .finally(function () {
        form.classList.remove('is-sending');
      });
  });
})();
