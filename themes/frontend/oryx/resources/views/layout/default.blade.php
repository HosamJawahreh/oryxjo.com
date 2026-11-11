@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $rtl = OryxContent::isRtl();
  $siteTitle = config('Site.title', 'ORYX — Smart Business Solutions');
  $pageTitleFull = !empty($seoMeta['title']) ? $seoMeta['title'] : ($pageTitle ?? $siteTitle);
  $metaDescription = $seoMeta['meta_descriptions'] ?? (config('Site.tagline') ?: OryxContent::t('common.meta_description'));
  $ogImage = $seoMeta['image'] ?? OryxContent::themeAsset('img/hero.jpg');
  $canonical = url()->current();
@endphp
<!DOCTYPE html>
<html lang="{{ $locale }}" dir="{{ $rtl ? 'rtl' : 'ltr' }}">
<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="csrf-token" content="{{ csrf_token() }}">
  <title>{{ $pageTitleFull }}</title>
  <meta name="description" content="{{ $metaDescription }}">
  @if(!empty($seoMeta['meta_keywords']))
  <meta name="keywords" content="{{ $seoMeta['meta_keywords'] }}">
  @endif
  <meta name="robots" content="index,follow,max-image-preview:large">
  <link rel="canonical" href="{{ $canonical }}">
  <meta property="og:site_name" content="{{ $siteTitle }}">
  <meta property="og:title" content="{{ $pageTitleFull }}">
  <meta property="og:description" content="{{ $metaDescription }}">
  <meta property="og:type" content="website">
  <meta property="og:url" content="{{ $canonical }}">
  <meta property="og:image" content="{{ $ogImage }}">
  <meta property="og:locale" content="{{ $locale === 'ar' ? 'ar_JO' : 'en_US' }}">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="{{ $pageTitleFull }}">
  <meta name="twitter:description" content="{{ $metaDescription }}">
  <meta name="twitter:image" content="{{ $ogImage }}">
  <link rel="icon" href="{{ asset('images/favicon.svg') }}" type="image/svg+xml">
  <link rel="icon" href="{{ asset('images/favicon.ico') }}" sizes="any">
  <link rel="icon" type="image/png" sizes="32x32" href="{{ asset('images/favicon-32.png') }}">
  <link rel="apple-touch-icon" href="{{ asset('images/apple-touch-icon.png') }}">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;600;700;800&family=Inter:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link rel="stylesheet" href="{{ OryxContent::themeAsset('css/oryx.css') }}?v=19">
  <link rel="stylesheet" href="{{ OryxContent::themeAsset('css/oryx-pages.css') }}?v=19">
  <link rel="stylesheet" href="{{ OryxContent::themeAsset('css/oryx-premium.css') }}?v=19">
  @stack('styles')
  <script type="application/ld+json">
  {!! json_encode([
    '@context' => 'https://schema.org',
    '@type' => 'Organization',
    'name' => 'ORYX — Smart Business Solutions',
    'alternateName' => 'ORYX',
    'slogan' => 'PEOPLE | TECHNOLOGY | GROWTH',
    'url' => url('/'),
    'logo' => OryxContent::themeAsset('img/logo.svg'),
    'email' => OryxContent::email(),
    'telephone' => OryxContent::phone(),
    'address' => [
      '@type' => 'PostalAddress',
      'streetAddress' => 'Al Madinah Al Munawarah St. — Complex No. 142, 5th Floor, Office 501',
      'addressLocality' => 'Amman',
      'addressCountry' => 'JO',
    ],
    'areaServed' => ['JO', 'IQ', 'Middle East'],
    'sameAs' => array_values(array_filter([
      OryxContent::setting('Site.linkedin'),
      OryxContent::setting('Site.facebook'),
      OryxContent::setting('Site.instagram'),
      OryxContent::setting('Site.youtube'),
    ])),
  ], JSON_UNESCAPED_SLASHES|JSON_UNESCAPED_UNICODE|JSON_PRETTY_PRINT) !!}
  </script>
  <noscript>
    <style>
      [data-reveal]{opacity:1!important;transform:none!important}
      .oryx-preloader{display:none!important}
    </style>
  </noscript>
</head>
<body class="oryx-body {{ $rtl ? 'is-rtl' : 'is-ltr' }} {{ trim($__env->yieldContent('body_class')) }}">
  <div id="oryxPreloader" class="oryx-preloader" role="status" aria-live="polite" aria-label="{{ OryxContent::t('common.loading') }}">
    <div class="oryx-preloader__inner">
      <img id="oryxPreloaderGif" class="oryx-preloader__gif" src="{{ asset('images/preloader.gif') }}" alt="" width="88" height="88">
      <div id="oryxPreloaderFallback" class="oryx-preloader__fallback" hidden aria-hidden="true"></div>
      <div class="oryx-preloader__brand">ORYX · PEOPLE | TECHNOLOGY | GROWTH</div>
    </div>
  </div>

  <a class="skip-link" href="#mainContent">{{ OryxContent::t('common.skip_to_content') }}</a>
  @include('elements.header')
  <main id="mainContent">
    @yield('content')
  </main>
  @include('elements.footer')
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script src="{{ OryxContent::themeAsset('js/oryx.js') }}?v=4"></script>
  @stack('scripts')
</body>
</html>
