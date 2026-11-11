@php
  use App\Helper\OryxContent;
  $eyebrow = $eyebrow ?? null;
  $title = $title ?? '';
  $lead = $lead ?? null;
@endphp
<section class="page-hero" aria-labelledby="pageHeroTitle">
  <div class="container page-hero__inner">
    @if(!empty($eyebrow))
      <p class="eyebrow">{{ $eyebrow }}</p>
    @endif
    <h1 class="page-hero__title" id="pageHeroTitle">{{ $title }}</h1>
    @if(!empty($lead))
      <p class="page-hero__lead">{{ $lead }}</p>
    @endif
  </div>
</section>
