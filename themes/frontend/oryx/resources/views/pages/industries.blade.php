@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';
  $items = ['government', 'telecom', 'enterprise'];
  $icons = [
    'government' => 'bi-building',
    'telecom' => 'bi-broadcast-pin',
    'enterprise' => 'bi-briefcase',
  ];
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('industries.eyebrow'),
  'title' => OryxContent::t('industries.title'),
  'lead' => OryxContent::t('industries.lead'),
])

<section class="page-band page-band--muted">
  <div class="container">
    <div class="row g-4">
      @foreach($items as $i => $key)
        <div class="col-12 col-md-4" data-reveal style="--reveal-delay: {{ $i * 80 }}ms">
          <article class="industry-card">
            <p class="eyebrow" aria-hidden="true"><i class="bi {{ $icons[$key] ?? 'bi-grid' }}"></i></p>
            <h3>{{ OryxContent::t('industries.items.'.$key.'.title') }}</h3>
            <p>{{ OryxContent::t('industries.items.'.$key.'.summary') }}</p>
            <a class="btn-outline-oryx mt-3" href="{{ url('/contact') }}">{{ OryxContent::t('common.learn_more') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
          </article>
        </div>
      @endforeach
    </div>
  </div>
</section>

<section class="cta-band">
  <div class="container" data-reveal>
    <h2 class="section-title">{{ OryxContent::t('contact.title') }}</h2>
    <p>{{ OryxContent::t('contact.lead') }}</p>
    <a class="btn-oryx" href="{{ url('/contact') }}">{{ OryxContent::t('common.get_in_touch') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
  </div>
</section>
@endsection
