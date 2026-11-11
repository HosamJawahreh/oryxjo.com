@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $rtl = OryxContent::isRtl();
  $siteTitle = config('Site.title', 'ORYX — Smart Business Solutions');
  $pageTitleFull = !empty($seoMeta['title']) ? $seoMeta['title'] : ($pageTitle ?? $siteTitle);
@endphp
<!DOCTYPE html>
<html lang="{{ $locale }}" dir="{{ $rtl ? 'rtl' : 'ltr' }}">
<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="csrf-token" content="{{ csrf_token() }}">
  <title>{{ $pageTitleFull }}</title>
  <meta name="description" content="{{ $seoMeta['meta_descriptions'] ?? config('Site.tagline') }}">
  @if(!empty($seoMeta['meta_keywords']))
  <meta name="keywords" content="{{ $seoMeta['meta_keywords'] }}">
  @endif
  <link rel="canonical" href="{{ url()->current() }}">
  <meta property="og:title" content="{{ $pageTitleFull }}">
  <meta property="og:description" content="{{ $seoMeta['meta_descriptions'] ?? config('Site.tagline') }}">
  <meta property="og:type" content="website">
  <meta property="og:url" content="{{ url()->current() }}">
  @if(!empty($seoMeta['image']))
  <meta property="og:image" content="{{ $seoMeta['image'] }}">
  @endif
  <link rel="icon" type="image/png" href="{{ asset('images/favicon.png') }}">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&family=Noto+Sans+Arabic:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link rel="stylesheet" href="{{ OryxContent::themeAsset('css/oryx.css') }}">
  <link rel="stylesheet" href="{{ OryxContent::themeAsset('css/oryx-pages.css') }}">
  @stack('styles')
</head>
<body class="oryx-body {{ $rtl ? 'is-rtl' : 'is-ltr' }} {{ trim($__env->yieldContent('body_class')) }}">
  <a class="skip-link" href="#mainContent">{{ OryxContent::t('common.skip_to_content') }}</a>
  @include('elements.header')
  <main id="mainContent">
    @yield('content')
  </main>
  @include('elements.footer')
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script src="{{ OryxContent::themeAsset('js/oryx.js') }}"></script>
  @stack('scripts')
</body>
</html>
