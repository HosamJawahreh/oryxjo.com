@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';

  $projects = [
    ['slug' => 'network-infrastructure-modernization', 'img' => 'project-telecom.jpg', 'pos' => '50% 30%'],
    ['slug' => 'cloud-transformation-program', 'img' => 'project-cloud.jpg', 'pos' => '62% 60%'],
    ['slug' => 'managed-it-services', 'img' => 'project-enterprise.jpg', 'pos' => '50% 40%'],
  ];
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('work.eyebrow'),
  'title' => OryxContent::t('work.title'),
  'lead' => OryxContent::t('work.lead'),
])

<section class="work" id="work">
  <div class="container py-4 py-xl-0">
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
              <p>{{ OryxContent::t('projects.'.$project['slug'].'.description') }}</p>
            </div>
            <a class="circle-link" href="{{ url('/contact') }}" aria-label="{{ OryxContent::t('work.discuss') }}"><i class="bi bi-arrow-{{ $arrow }}"></i></a>
          </article>
        </div>
      @endforeach
    </div>

    <div class="text-center mt-4 mt-xl-5 pb-4" data-reveal>
      <a class="btn-outline-oryx btn-outline-oryx--light" href="{{ url('/contact') }}">{{ OryxContent::t('work.discuss') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
    </div>
  </div>
</section>
@endsection
