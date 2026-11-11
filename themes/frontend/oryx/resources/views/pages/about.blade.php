@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';

  $steps = [
    ['key' => 'understand', 'tone' => 'blue', 'icon' => 'bi-search'],
    ['key' => 'design', 'tone' => 'orange', 'icon' => 'bi-lightbulb'],
    ['key' => 'implement', 'tone' => 'blue', 'icon' => 'bi-gear'],
    ['key' => 'support', 'tone' => 'orange', 'icon' => 'bi-graph-up-arrow'],
  ];

  $stats = [
    ['key' => 'experience', 'icon' => 'bi-trophy', 'count' => 25, 'suffix' => '+'],
    ['key' => 'projects', 'icon' => 'bi-people', 'count' => 100, 'suffix' => '+'],
    ['key' => 'clients', 'icon' => 'bi-bar-chart-fill', 'count' => 50, 'suffix' => '+'],
    ['key' => 'satisfaction', 'icon' => 'bi-shield-shaded', 'count' => 99, 'suffix' => '%'],
  ];
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('about.eyebrow'),
  'title' => OryxContent::t('about.title'),
  'lead' => OryxContent::t('about.lead'),
])

<section class="page-band" id="about-story">
  <div class="container story-grid">
    <div class="story-block" data-reveal>
      <p class="eyebrow">{{ OryxContent::t('about.company') }}</p>
      <h2 class="section-title">{{ OryxContent::t('about.story_title') }}</h2>
      <p>{{ OryxContent::t('about.story') }}</p>
      <div class="motto-strip" aria-label="{{ OryxContent::t('about.tagline') }}">
        <span>{{ OryxContent::t('why.motto_people') }}</span>
        <span>{{ OryxContent::t('why.motto_technology') }}</span>
        <span>{{ OryxContent::t('why.motto_growth') }}</span>
      </div>
    </div>
    <div class="story-block" data-reveal>
      <h2 class="section-title">{{ OryxContent::t('about.mission_title') }}</h2>
      <p>{{ OryxContent::t('about.mission') }}</p>
      <h2 class="section-title mt-4">{{ OryxContent::t('about.vision_title') }}</h2>
      <p>{{ OryxContent::t('about.vision') }}</p>
      <a class="btn-oryx mt-4" href="{{ url('/contact') }}">{{ OryxContent::t('about.cta') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
    </div>
  </div>
</section>

<section class="why" id="why-oryx">
  <div class="why__panel" aria-hidden="true">
    <img class="why__photo" src="{{ OryxContent::themeAsset('img/why.jpg') }}" alt="" loading="lazy">
  </div>
  <div class="container why__inner">
    <div class="why__copy" data-reveal>
      <p class="eyebrow">{{ OryxContent::t('why.eyebrow') }}</p>
      <h2 class="section-title">{{ OryxContent::t('why.title_before') }} <span class="c-orange">{{ OryxContent::t('why.title_accent') }}</span></h2>
      <p class="why__text">{{ OryxContent::t('why.text') }}</p>
      <a class="btn-oryx btn-oryx--lg" href="{{ url('/contact') }}">{{ OryxContent::t('about.cta') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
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
@endsection
