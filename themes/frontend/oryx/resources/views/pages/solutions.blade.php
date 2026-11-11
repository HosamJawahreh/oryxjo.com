@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';

  $core = [
    ['slug' => 'cloud-infrastructure', 'img' => 'solution-cloud.jpg', 'pos' => '79% 70%', 'icon' => 'bi-cloud'],
    ['slug' => 'telecom-network', 'img' => 'solution-telecom.jpg', 'pos' => '52% 100%', 'icon' => 'bi-broadcast-pin'],
    ['slug' => 'cybersecurity', 'img' => 'solution-cyber.jpg', 'pos' => '50% 100%', 'icon' => 'bi-lock-fill'],
    ['slug' => 'digital-transformation', 'img' => 'solution-digital.jpg', 'pos' => '62% 40%', 'icon' => 'bi-bar-chart-line'],
  ];

  $cmsServices = collect();
  try {
    $cmsServices = OryxContent::services(false);
  } catch (\Throwable $e) {
    $cmsServices = collect();
  }

  $coreSlugs = collect($core)->pluck('slug');
  $extraFromCms = $cmsServices->filter(function ($item) use ($coreSlugs) {
    return !$coreSlugs->contains($item->slug);
  });

  $langServices = __('oryx.services');
  $extraFromLang = [];
  if (is_array($langServices)) {
    foreach ($langServices as $slug => $row) {
      if ($coreSlugs->contains($slug)) {
        continue;
      }
      $extraFromLang[] = [
        'slug' => $slug,
        'title' => $row['title'] ?? $slug,
        'summary' => $row['summary'] ?? '',
        'draft_note' => $row['draft_note'] ?? null,
        'is_draft' => !empty($row['draft_note']),
      ];
    }
  }
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('solutions.eyebrow'),
  'title' => OryxContent::t('solutions.title'),
  'lead' => OryxContent::t('solutions.lead'),
])

<section class="solutions page-band--muted" id="solutions">
  <div class="container">
    <div class="row solutions__grid">
      @foreach($core as $i => $item)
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

@if($extraFromCms->isNotEmpty() || !empty($extraFromLang))
<section class="page-band" id="additional-services">
  <div class="container">
    <div class="section-head mb-4" data-reveal>
      <div>
        <p class="eyebrow">{{ OryxContent::t('nav.services') }}</p>
        <h2 class="section-title">{{ OryxContent::t('draft.services_intro') }}</h2>
      </div>
      <p class="section-head__text">{{ OryxContent::t('draft.disclaimer') }}</p>
    </div>

    <div class="row g-4">
      @if($extraFromCms->isNotEmpty())
        @foreach($extraFromCms as $i => $service)
          @php
            $isDraft = OryxContent::meta($service, 'is_draft') === '1';
            $title = $service->title;
            $summaryKey = 'services.'.$service->slug.'.summary';
            $summary = filled($service->excerpt) ? $service->excerpt : OryxContent::t($summaryKey);
            if ($summary === $summaryKey) {
              $summary = '';
            }
            $draftKey = 'services.'.$service->slug.'.draft_note';
            $draftText = OryxContent::t($draftKey);
            if ($draftText === $draftKey || strtolower((string) $draftText) === 'null') {
              $draftText = OryxContent::t('draft.draft_note');
            }
          @endphp
          <div class="col-12 col-md-6 col-xl-4" data-reveal style="--reveal-delay: {{ $i * 60 }}ms">
            <article class="service-tile">
              <div class="service-tile__meta">
                @if($isDraft)
                  <span class="draft-badge">{{ OryxContent::t('draft.label') }}</span>
                @endif
              </div>
              <h3>{{ $title }}</h3>
              @if($summary)<p>{{ $summary }}</p>@endif
              @if($isDraft)
                <p class="draft-note">{{ $draftText }}</p>
              @endif
              <a class="btn-outline-oryx mt-3" href="{{ url('/'.$service->slug) }}">{{ OryxContent::t('common.learn_more') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
            </article>
          </div>
        @endforeach
      @else
        @foreach($extraFromLang as $i => $service)
          <div class="col-12 col-md-6 col-xl-4" data-reveal style="--reveal-delay: {{ $i * 60 }}ms">
            <article class="service-tile">
              <div class="service-tile__meta">
                @if(!empty($service['is_draft']))
                  <span class="draft-badge">{{ OryxContent::t('draft.label') }}</span>
                @endif
              </div>
              <h3>{{ $service['title'] }}</h3>
              @if(!empty($service['summary']))<p>{{ $service['summary'] }}</p>@endif
              @if(!empty($service['draft_note']))
                <p class="draft-note">{{ $service['draft_note'] }}</p>
              @endif
              <a class="btn-outline-oryx mt-3" href="{{ url('/'.$service['slug']) }}">{{ OryxContent::t('common.learn_more') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
            </article>
          </div>
        @endforeach
      @endif
    </div>
  </div>
</section>
@endif

<section class="cta-band">
  <div class="container" data-reveal>
    <h2 class="section-title">{{ OryxContent::t('contact.title') }}</h2>
    <p>{{ OryxContent::t('contact.lead') }}</p>
    <a class="btn-oryx" href="{{ url('/contact') }}">{{ OryxContent::t('common.get_in_touch') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
  </div>
</section>
@endsection
