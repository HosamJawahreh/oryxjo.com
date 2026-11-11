@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';

  $solutions = [
    ['slug' => 'cloud-infrastructure', 'img' => 'solution-cloud.jpg', 'pos' => '79% 70%', 'icon' => 'bi-cloud'],
    ['slug' => 'telecom-network', 'img' => 'solution-telecom.jpg', 'pos' => '52% 100%', 'icon' => 'bi-broadcast-pin'],
    ['slug' => 'cybersecurity', 'img' => 'solution-cyber.jpg', 'pos' => '50% 100%', 'icon' => 'bi-lock-fill'],
    ['slug' => 'digital-transformation', 'img' => 'solution-digital.jpg', 'pos' => '62% 40%', 'icon' => 'bi-bar-chart-line'],
  ];

  $steps = [
    ['key' => 'understand', 'tone' => 'blue', 'icon' => 'bi-search'],
    ['key' => 'design', 'tone' => 'orange', 'icon' => 'bi-lightbulb'],
    ['key' => 'implement', 'tone' => 'blue', 'icon' => 'bi-gear'],
    ['key' => 'support', 'tone' => 'orange', 'icon' => 'bi-graph-up-arrow'],
  ];

  $projects = [
    ['slug' => 'network-infrastructure-modernization', 'img' => 'project-telecom.jpg', 'pos' => '50% 30%'],
    ['slug' => 'cloud-transformation-program', 'img' => 'project-cloud.jpg', 'pos' => '62% 60%'],
    ['slug' => 'managed-it-services', 'img' => 'project-enterprise.jpg', 'pos' => '50% 40%'],
  ];

  $stats = [
    ['key' => 'experience', 'icon' => 'bi-trophy', 'count' => 25, 'suffix' => '+'],
    ['key' => 'projects', 'icon' => 'bi-people', 'count' => 100, 'suffix' => '+'],
    ['key' => 'clients', 'icon' => 'bi-bar-chart-fill', 'count' => 50, 'suffix' => '+'],
    ['key' => 'satisfaction', 'icon' => 'bi-shield-shaded', 'count' => 99, 'suffix' => '%'],
  ];

  $offices = ['amman', 'erbil'];
@endphp

{{-- HERO --}}
<section class="hero" id="home">
  <div class="hero__media" aria-hidden="true">
    <img src="{{ OryxContent::themeAsset('img/hero.jpg') }}" alt="" width="1728" height="1222" fetchpriority="high">
  </div>
  <div class="container hero__inner">
    <p class="eyebrow eyebrow--hero" data-reveal>
      <span class="c-sky">{{ OryxContent::t('hero.people') }}</span>
      <span class="sep">|</span>
      <span class="c-sky">{{ OryxContent::t('hero.technology') }}</span>
      <span class="sep">|</span>
      <span class="c-orange">{{ OryxContent::t('hero.growth') }}</span>
    </p>
    <h1 class="hero__title" data-reveal>
      {{ OryxContent::t('hero.title_line1') }}<br>
      {{ OryxContent::t('hero.title_line2') }}<br>
      <span class="c-orange">{{ OryxContent::t('hero.title_accent') }}</span>
    </h1>
    <p class="hero__lead" data-reveal>{{ OryxContent::t('hero.lead') }}</p>
    <div class="hero__actions" data-reveal>
      <a class="btn-oryx btn-oryx--lg" href="{{ url('/contact') }}">{{ OryxContent::t('hero.cta_primary') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
      <a class="btn-ghost btn-ghost--lg" href="#solutions">{{ OryxContent::t('hero.cta_secondary') }} <i class="bi bi-arrow-down"></i></a>
    </div>
    <ul class="hero__values" data-reveal>
      <li><i class="bi bi-people-fill"></i><span>{{ OryxContent::t('hero.value_business') }}</span></li>
      <li><i class="bi bi-gear-fill"></i><span>{{ OryxContent::t('hero.value_technology') }}</span></li>
      <li><i class="bi bi-bar-chart-fill"></i><span>{{ OryxContent::t('hero.value_growth') }}</span></li>
    </ul>
    <div class="hero__location"><i class="bi bi-geo-alt-fill"></i> {{ OryxContent::t('hero.location') }}</div>
  </div>
</section>

{{-- TRUSTED --}}
<section class="trusted" aria-label="{{ OryxContent::t('trusted.aria') }}">
  <div class="container trusted__inner">
    <p class="trusted__title">{{ OryxContent::t('trusted.title_line1') }}<br>{{ OryxContent::t('trusted.title_line2') }}</p>
    <ul class="trusted__logos">
      <li class="trusted__logo trusted__logo--orange">
        <img class="partner-logo" src="{{ OryxContent::themeAsset('img/partner-orange.svg') }}" alt="Orange" width="80" height="48" loading="lazy">
      </li>
      <li class="trusted__logo trusted__logo--umniah">
        <img class="partner-logo" src="{{ OryxContent::themeAsset('img/partner-umniah.svg') }}" alt="Umniah" width="120" height="40" loading="lazy">
      </li>
      <li class="trusted__logo trusted__logo--zain">
        <img class="partner-logo" src="{{ OryxContent::themeAsset('img/partner-zain.svg') }}" alt="Zain" width="140" height="40" loading="lazy">
      </li>
    </ul>
    <span class="trusted__divider" aria-hidden="true"></span>
    <p class="trusted__text">{{ OryxContent::t('trusted.text') }}</p>
  </div>
</section>

{{-- SOLUTIONS --}}
<section class="solutions" id="solutions">
  <div class="container">
    <div class="section-head section-head--solutions">
      <div class="section-head__title" data-reveal>
        <p class="eyebrow">{{ OryxContent::t('solutions.eyebrow') }}</p>
        <h2 class="section-title">{{ OryxContent::t('solutions.title') }}</h2>
      </div>
      <p class="section-head__text" data-reveal>{{ OryxContent::t('solutions.lead') }}</p>
      <a class="btn-outline-oryx" href="{{ url('/solutions') }}" data-reveal>{{ OryxContent::t('solutions.cta') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
    </div>

    <div class="row solutions__grid">
      @foreach($solutions as $i => $item)
        <div class="col-12 col-sm-6 col-xl-3">
          <article class="solution-card" data-reveal style="--reveal-delay: {{ $i * 90 }}ms">
            <div class="solution-card__media">
              <img src="{{ OryxContent::themeAsset('img/'.$item['img']) }}" alt="" loading="lazy" style="object-position: {{ $item['pos'] }}">
            </div>
            <div class="solution-card__tab" aria-hidden="true"><i class="bi {{ $item['icon'] }}"></i></div>
            <div class="solution-card__body">
              <h3>{{ OryxContent::t('solutions.items.'.$item['slug'].'.title') }}</h3>
              <p>{{ OryxContent::t('solutions.items.'.$item['slug'].'.summary') }}</p>
            </div>
            <a class="circle-link" href="{{ url('/'.$item['slug']) }}" aria-label="{{ OryxContent::t('solutions.learn_more') }}: {{ OryxContent::t('solutions.items.'.$item['slug'].'.title') }}"><i class="bi bi-arrow-{{ $arrow }}"></i></a>
          </article>
        </div>
      @endforeach
    </div>
  </div>
</section>

{{-- WHY ORYX --}}
<section class="why" id="why-oryx">
  <div class="why__panel" aria-hidden="true">
    <img class="why__photo" src="{{ OryxContent::themeAsset('img/why.jpg') }}" alt="" loading="lazy">
  </div>
  <div class="container why__inner">
    <div class="why__copy" data-reveal>
      <p class="eyebrow">{{ OryxContent::t('why.eyebrow') }}</p>
      <h2 class="section-title">{{ OryxContent::t('why.title_before') }} <span class="c-orange">{{ OryxContent::t('why.title_accent') }}</span></h2>
      <p class="why__text">{{ OryxContent::t('why.text') }}</p>
      <a class="btn-oryx btn-oryx--lg" href="{{ url('/about') }}#why-oryx">{{ OryxContent::t('why.cta') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
    </div>

    <div class="why__board">
      <ul class="why__stats">
        @foreach($stats as $i => $stat)
          <li data-reveal @if($i) style="--reveal-delay:{{ $i * 80 }}ms" @endif>
            <i class="bi {{ $stat['icon'] }}"></i>
            <div>
              <strong data-count="{{ $stat['count'] }}" data-suffix="{{ $stat['suffix'] }}">{{ OryxContent::t('why.stats.'.$stat['key'].'.value') }}</strong>
              <span>{{ OryxContent::t('why.stats.'.$stat['key'].'.label') }}</span>
            </div>
          </li>
        @endforeach
      </ul>
      <p class="why__motto" aria-hidden="true">
        <span>{{ OryxContent::t('why.motto_people') }}</span>
        <span>{{ OryxContent::t('why.motto_technology') }}</span>
        <span>{{ OryxContent::t('why.motto_growth') }}</span>
      </p>
    </div>
  </div>
</section>

{{-- APPROACH --}}
<section class="approach" id="approach">
  <div class="approach__media" aria-hidden="true">
    <img src="{{ OryxContent::themeAsset('img/approach.jpg') }}" alt="" loading="lazy">
  </div>
  <div class="container approach__inner">
    <div class="approach__head" data-reveal>
      <p class="eyebrow">{{ OryxContent::t('approach.eyebrow') }}</p>
      <h2 class="section-title">{{ OryxContent::t('approach.title') }}</h2>
    </div>
    <p class="approach__note" data-reveal>{{ OryxContent::t('approach.lead') }}</p>

    <ol class="steps">
      @foreach($steps as $i => $step)
        <li class="step step--{{ $step['tone'] }}" data-reveal style="--reveal-delay: {{ $i * 90 }}ms">
          <div class="step__top">
            <span class="step__num">{{ OryxContent::t('approach.steps.'.$step['key'].'.number') }}</span>
            <i class="bi {{ $step['icon'] }} step__icon"></i>
            @if($i < 3)<span class="step__line" aria-hidden="true"></span>@endif
          </div>
          <h3>{{ OryxContent::t('approach.steps.'.$step['key'].'.title') }}</h3>
          <p>{{ OryxContent::t('approach.steps.'.$step['key'].'.text') }}</p>
          @if($i < 3)<i class="bi bi-arrow-{{ $arrow }} step__arrow" aria-hidden="true"></i>@endif
        </li>
      @endforeach
    </ol>
  </div>
</section>

{{-- OUR WORK --}}
<section class="work" id="work">
  <div class="container">
    <div class="section-head section-head--work">
      <div class="section-head__title" data-reveal>
        <p class="eyebrow">{{ OryxContent::t('work.eyebrow') }}</p>
        <h2 class="section-title">{{ OryxContent::t('work.title') }}</h2>
      </div>
      <p class="section-head__text" data-reveal>{{ OryxContent::t('work.lead') }}</p>
      <a class="btn-outline-oryx btn-outline-oryx--light" href="{{ url('/our-work') }}" data-reveal>{{ OryxContent::t('work.cta') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
    </div>

    <div class="row work__grid">
      @foreach($projects as $i => $project)
        <div class="col-12 col-md-6 col-xl-4">
          <article class="project-card" data-reveal style="--reveal-delay: {{ $i * 90 }}ms">
            <div class="project-card__media">
              <img src="{{ OryxContent::themeAsset('img/'.$project['img']) }}" alt="" loading="lazy" style="object-position: {{ $project['pos'] }}">
              <span class="project-card__tag">{{ OryxContent::t('projects.'.$project['slug'].'.industry') }}</span>
            </div>
            <div class="project-card__body">
              <h3>{{ OryxContent::t('projects.'.$project['slug'].'.title') }}</h3>
              <p>{{ OryxContent::t('projects.'.$project['slug'].'.summary') }}</p>
            </div>
            <a class="circle-link" href="{{ url('/contact') }}" aria-label="{{ OryxContent::t('work.discuss') }}"><i class="bi bi-arrow-{{ $arrow }}"></i></a>
          </article>
        </div>
      @endforeach
    </div>
  </div>
</section>

{{-- LOCATIONS TEASER --}}
<section class="locations-teaser" id="locations">
  <div class="container">
    <div class="section-head mb-4" data-reveal>
      <div>
        <p class="eyebrow">{{ OryxContent::t('locations.eyebrow') }}</p>
        <h2 class="section-title">{{ OryxContent::t('locations.title') }}</h2>
      </div>
      <p class="section-head__text">{{ OryxContent::t('locations.lead') }}</p>
    </div>
    <div class="row g-4">
      @foreach($offices as $officeKey)
        @php
          $address = OryxContent::t('locations.offices.'.$officeKey.'.address');
          $mapUrl = OryxContent::t('locations.offices.'.$officeKey.'.map_url');
          if ($mapUrl === 'locations.offices.'.$officeKey.'.map_url') {
            $mapUrl = 'https://www.google.com/maps/search/?api=1&query='.rawurlencode($address);
          }
        @endphp
        <div class="col-12 col-md-6" data-reveal>
          <article class="location-card">
            <h3>{{ OryxContent::t('locations.offices.'.$officeKey.'.city') }}</h3>
            <p>{{ $locale === 'ar' ? $address : OryxContent::t('locations.offices.'.$officeKey.'.address_en') }}</p>
            <div class="location-card__actions">
              <a class="btn-outline-oryx" href="{{ $mapUrl }}" target="_blank" rel="noopener noreferrer">{{ OryxContent::t('locations.get_directions') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
            </div>
          </article>
        </div>
      @endforeach
    </div>
  </div>
</section>

{{-- CONTACT CTA --}}
<section class="contact" id="contact">
  <div class="contact__swoosh" aria-hidden="true"></div>
  <img class="contact__building" src="{{ OryxContent::themeAsset('img/contact-building.jpg') }}" alt="" loading="lazy" aria-hidden="true">
  <div class="container contact__inner">
    <div class="contact__copy" data-reveal>
      <p class="eyebrow">{{ OryxContent::t('contact.eyebrow') }}</p>
      <h2 class="section-title">{{ OryxContent::t('contact.title') }}</h2>
      <p class="contact__text">{{ OryxContent::t('contact.lead') }}</p>
      <ul class="contact__details">
        <li><i class="bi bi-geo-alt-fill"></i><span>{{ OryxContent::t('contact.location_label') }}</span></li>
        <li><i class="bi bi-telephone-fill"></i><a href="tel:{{ OryxContent::t('common.phone_tel') }}">{{ OryxContent::phone() }}</a></li>
        <li><i class="bi bi-envelope-fill"></i><a href="mailto:{{ OryxContent::email() }}">{{ OryxContent::email() }}</a></li>
        <li class="contact__social">
          <a href="#" aria-label="{{ OryxContent::t('contact.social.linkedin') }}"><i class="bi bi-linkedin"></i></a>
          <a href="#" aria-label="{{ OryxContent::t('contact.social.facebook') }}"><i class="bi bi-facebook"></i></a>
          <a href="#" aria-label="{{ OryxContent::t('contact.social.instagram') }}"><i class="bi bi-instagram"></i></a>
          <a href="#" aria-label="{{ OryxContent::t('contact.social.youtube') }}"><i class="bi bi-youtube"></i></a>
        </li>
      </ul>
    </div>

    <form class="contact-form" action="{{ route('front.contact') }}" method="post" novalidate data-reveal>
      @csrf
      @if(session('success'))
        <div class="contact-form__alert alert alert-success" role="status">{{ session('success') }}</div>
      @elseif(session('error'))
        <div class="contact-form__alert alert alert-danger" role="alert">{{ session('error') }}</div>
      @elseif($errors->any())
        <div class="contact-form__alert alert alert-danger" role="alert">{{ OryxContent::t('contact.errors.invalid') }}</div>
      @endif

      <div class="row g-form">
        <div class="col-12 col-sm-6">
          <label class="visually-hidden" for="home-first-name">{{ OryxContent::t('contact.form.name') }}</label>
          <input class="form-control @error('first_name') is-invalid @enderror" id="home-first-name" name="first_name" type="text" value="{{ old('first_name') }}" placeholder="{{ OryxContent::t('contact.form.name_placeholder') }}" autocomplete="given-name" maxlength="120" required>
          @error('first_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
        </div>
        <div class="col-12 col-sm-6">
          <label class="visually-hidden" for="home-last-name">{{ OryxContent::t('contact.form.name') }}</label>
          <input class="form-control @error('last_name') is-invalid @enderror" id="home-last-name" name="last_name" type="text" value="{{ old('last_name') }}" placeholder="{{ OryxContent::t('contact.form.name') }}" autocomplete="family-name" maxlength="120">
          @error('last_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
        </div>
        <div class="col-12 col-sm-6">
          <label class="visually-hidden" for="home-email">{{ OryxContent::t('contact.form.email') }}</label>
          <input class="form-control @error('email') is-invalid @enderror" id="home-email" name="email" type="email" value="{{ old('email') }}" placeholder="{{ OryxContent::t('contact.form.email_placeholder') }}" autocomplete="email" maxlength="160" required>
          @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
        </div>
        <div class="col-12 col-sm-6">
          <label class="visually-hidden" for="home-phone">{{ OryxContent::t('contact.form.phone') }}</label>
          <input class="form-control @error('phone_number') is-invalid @enderror" id="home-phone" name="phone_number" type="tel" value="{{ old('phone_number') }}" placeholder="{{ OryxContent::t('contact.form.phone_placeholder') }}" autocomplete="tel" maxlength="40" required>
          @error('phone_number')<div class="invalid-feedback">{{ $message }}</div>@enderror
        </div>
        <div class="col-12">
          <label class="visually-hidden" for="home-message">{{ OryxContent::t('contact.form.message') }}</label>
          <textarea class="form-control @error('message') is-invalid @enderror" id="home-message" name="message" placeholder="{{ OryxContent::t('contact.form.message_placeholder') }}" maxlength="4000" required>{{ old('message') }}</textarea>
          @error('message')<div class="invalid-feedback">{{ $message }}</div>@enderror
        </div>
        <div class="col-12">
          <button class="btn-oryx btn-oryx--block" type="submit">
            <span class="btn-label">{{ OryxContent::t('contact.form.submit') }} <i class="bi bi-arrow-{{ $arrow }}"></i></span>
          </button>
        </div>
      </div>
    </form>
  </div>
</section>
@endsection
