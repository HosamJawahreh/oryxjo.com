@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';
  $social = array_filter([
    'linkedin' => OryxContent::setting('Site.linkedin'),
    'facebook' => OryxContent::setting('Site.facebook'),
    'instagram' => OryxContent::setting('Site.instagram'),
    'youtube' => OryxContent::setting('Site.youtube'),
  ]);
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('contact.eyebrow'),
  'title' => OryxContent::t('contact.title'),
  'lead' => OryxContent::t('contact.lead'),
])

<section class="contact" id="contact">
  <div class="container contact__inner">
    <div class="contact__copy" data-reveal>
      <p class="eyebrow">{{ OryxContent::t('contact.eyebrow') }}</p>
      <h2 class="section-title">{{ OryxContent::t('contact.title') }}</h2>
      <p class="contact__text">{{ OryxContent::t('contact.lead') }}</p>
      <ul class="contact__details">
        <li>
          <i class="bi bi-geo-alt-fill" aria-hidden="true"></i>
          <div>
            <strong>{{ OryxContent::t('nav.locations') }}</strong><br>
            <span>{{ OryxContent::t('contact.location_label') }}</span>
          </div>
        </li>
        <li>
          <i class="bi bi-telephone-fill" aria-hidden="true"></i>
          <div>
            <strong>{{ OryxContent::t('contact.form.phone') }}</strong><br>
            <a href="tel:{{ OryxContent::t('common.phone_tel') }}">{{ OryxContent::phone() }}</a>
          </div>
        </li>
        <li>
          <i class="bi bi-envelope-fill" aria-hidden="true"></i>
          <div>
            <strong>{{ OryxContent::t('contact.form.email') }}</strong><br>
            <a href="mailto:{{ OryxContent::email() }}">{{ OryxContent::email() }}</a>
          </div>
        </li>
      </ul>
      @if($social)
        <div class="contact__social mt-4">
          @foreach($social as $network => $url)
            <a href="{{ $url }}" target="_blank" rel="noopener noreferrer" aria-label="{{ OryxContent::t('contact.social.'.$network) }}"><i class="bi bi-{{ $network }}"></i></a>
          @endforeach
        </div>
      @endif
    </div>

    <form id="contactForm" class="contact-form" action="{{ route('front.contact') }}" method="post" novalidate data-reveal>
      @csrf

      @if(session('success'))
        <div class="contact-form__alert alert alert-success" role="status" aria-live="polite">{{ session('success') }}</div>
      @elseif(session('error'))
        <div class="contact-form__alert alert alert-danger" role="alert">{{ session('error') }}</div>
      @elseif($errors->any())
        <div class="contact-form__alert alert alert-danger" role="alert">
          {{ OryxContent::t('contact.errors.invalid') }}
          <ul class="mb-0 mt-2">
            @foreach($errors->all() as $error)
              <li>{{ $error }}</li>
            @endforeach
          </ul>
        </div>
      @else
        <div class="contact-form__alert" hidden role="status" aria-live="polite"></div>
      @endif

      <div class="row g-form">
        <div class="col-12 col-sm-6">
          <label class="contact-label" for="contact-first-name">{{ OryxContent::t('contact.form.name') }} *</label>
          <input
            class="form-control @error('first_name') is-invalid @enderror"
            id="contact-first-name"
            name="first_name"
            type="text"
            value="{{ old('first_name') }}"
            placeholder="{{ OryxContent::t('contact.form.name_placeholder') }}"
            autocomplete="given-name"
            maxlength="120"
            required
          >
          @error('first_name')
            <div class="invalid-feedback">{{ $message }}</div>
          @else
            <div class="invalid-feedback">{{ OryxContent::t('contact.errors.name') }}</div>
          @enderror
        </div>
        <div class="col-12 col-sm-6">
          <label class="contact-label" for="contact-last-name">{{ OryxContent::t('contact.form.name') }}</label>
          <input
            class="form-control @error('last_name') is-invalid @enderror"
            id="contact-last-name"
            name="last_name"
            type="text"
            value="{{ old('last_name') }}"
            placeholder="{{ OryxContent::t('contact.form.name') }}"
            autocomplete="family-name"
            maxlength="120"
          >
          @error('last_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
        </div>
        <div class="col-12 col-sm-6">
          <label class="contact-label" for="contact-email">{{ OryxContent::t('contact.form.email') }} *</label>
          <input
            class="form-control @error('email') is-invalid @enderror"
            id="contact-email"
            name="email"
            type="email"
            value="{{ old('email') }}"
            placeholder="{{ OryxContent::t('contact.form.email_placeholder') }}"
            autocomplete="email"
            maxlength="160"
            required
          >
          @error('email')
            <div class="invalid-feedback">{{ $message }}</div>
          @else
            <div class="invalid-feedback">{{ OryxContent::t('contact.errors.email') }}</div>
          @enderror
        </div>
        <div class="col-12 col-sm-6">
          <label class="contact-label" for="contact-phone">{{ OryxContent::t('contact.form.phone') }} *</label>
          <input
            class="form-control @error('phone_number') is-invalid @enderror"
            id="contact-phone"
            name="phone_number"
            type="tel"
            value="{{ old('phone_number') }}"
            placeholder="{{ OryxContent::t('contact.form.phone_placeholder') }}"
            autocomplete="tel"
            maxlength="40"
            required
          >
          @error('phone_number')
            <div class="invalid-feedback">{{ $message }}</div>
          @else
            <div class="invalid-feedback">{{ OryxContent::t('contact.errors.phone') }}</div>
          @enderror
        </div>
        <div class="col-12">
          <label class="contact-label" for="contact-message">{{ OryxContent::t('contact.form.message') }} *</label>
          <textarea
            class="form-control @error('message') is-invalid @enderror"
            id="contact-message"
            name="message"
            placeholder="{{ OryxContent::t('contact.form.message_placeholder') }}"
            maxlength="4000"
            rows="5"
            required
          >{{ old('message') }}</textarea>
          @error('message')
            <div class="invalid-feedback">{{ $message }}</div>
          @else
            <div class="invalid-feedback">{{ OryxContent::t('contact.errors.message') }}</div>
          @enderror
        </div>
        <div class="col-12">
          <p class="contact-hint">{{ OryxContent::t('contact.form.required_hint') }}</p>
          <button class="btn-oryx btn-oryx--block" type="submit">
            <span class="btn-label">{{ OryxContent::t('contact.form.submit') }} <i class="bi bi-arrow-{{ $arrow }}"></i></span>
          </button>
        </div>
      </div>
    </form>
  </div>
</section>
@endsection
