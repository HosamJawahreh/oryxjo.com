@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';
  $offices = ['amman', 'erbil'];
@endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('locations.eyebrow'),
  'title' => OryxContent::t('locations.title'),
  'lead' => OryxContent::t('locations.lead'),
])

<section class="page-band page-band--muted" id="locations">
  <div class="container">
    <div class="row g-4">
      @foreach($offices as $i => $officeKey)
        @php
          $city = OryxContent::t('locations.offices.'.$officeKey.'.city');
          $addressNative = OryxContent::t('locations.offices.'.$officeKey.'.address');
          $addressEn = OryxContent::t('locations.offices.'.$officeKey.'.address_en');
          $displayAddress = $locale === 'ar' ? $addressNative : $addressEn;
          $queryAddress = $addressNative;
          $mapUrl = OryxContent::t('locations.offices.'.$officeKey.'.map_url');
          if ($mapUrl === 'locations.offices.'.$officeKey.'.map_url') {
            $mapUrl = 'https://www.google.com/maps/search/?api=1&query='.rawurlencode($queryAddress);
          }
          $embedSrc = 'https://maps.google.com/maps?q='.rawurlencode($queryAddress).'&output=embed';
        @endphp
        <div class="col-12 col-lg-6" data-reveal style="--reveal-delay: {{ $i * 80 }}ms">
          <article class="location-card">
            <h3>{{ $city }}</h3>
            <p>{{ $displayAddress }}</p>
            @if($locale !== 'ar' && $addressNative !== $addressEn)
              <p lang="ar">{{ $addressNative }}</p>
            @endif
            <div class="location-card__actions">
              <a class="btn-oryx" href="{{ $mapUrl }}" target="_blank" rel="noopener noreferrer">
                {{ OryxContent::t('locations.get_directions') }} <i class="bi bi-arrow-{{ $arrow }}"></i>
              </a>
            </div>
            <iframe
              class="location-map"
              title="{{ $city }}"
              src="{{ $embedSrc }}"
              loading="lazy"
              referrerpolicy="no-referrer-when-downgrade"
              allowfullscreen
            ></iframe>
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
