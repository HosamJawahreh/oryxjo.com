@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';

  try {
    $insights = OryxContent::insights(12);
  } catch (\Throwable $e) {
    $insights = collect();
  }
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('insights.eyebrow'),
  'title' => OryxContent::t('insights.title'),
  'lead' => OryxContent::t('insights.lead'),
])

<section class="page-band page-band--muted">
  <div class="container">
    @if($insights->isEmpty())
      <div class="insight-empty" data-reveal role="status">
        <p class="mb-0">{{ OryxContent::t('insights.empty') }}</p>
      </div>
    @else
      <div class="row g-4">
        @foreach($insights as $i => $post)
          @php
            $href = url('/blog/'.$post->slug);
            $published = $post->publish_on ? \Illuminate\Support\Carbon::parse($post->publish_on)->format('M j, Y') : null;
          @endphp
          <div class="col-12 col-md-6 col-xl-4" data-reveal style="--reveal-delay: {{ $i * 60 }}ms">
            <article class="insight-card">
              @if($published)
                <p class="insight-card__meta">{{ OryxContent::t('insights.published_on') }} {{ $published }}</p>
              @endif
              <h3>{{ $post->title }}</h3>
              @if(!empty($post->excerpt))
                <p>{{ $post->excerpt }}</p>
              @endif
              <a class="btn-outline-oryx mt-3" href="{{ $href }}">{{ OryxContent::t('insights.read_more') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
            </article>
          </div>
        @endforeach
      </div>
    @endif
  </div>
</section>
@endsection
