@php use App\Helper\OryxContent; @endphp
<footer class="site-footer">
  <div class="container footer__inner">
    <a class="footer__brand" href="{{ url('/') }}">
      <img class="oryx-logo" src="{{ OryxContent::themeAsset('img/logo-footer.svg') }}" alt="{{ OryxContent::t('common.brand') }}" width="240" height="72">
    </a>
    <nav class="footer__nav" aria-label="{{ OryxContent::t('footer.nav_aria') }}">
      <a href="{{ url('/about') }}">{{ OryxContent::t('nav.about') }}</a>
      <a href="{{ url('/solutions') }}">{{ OryxContent::t('nav.solutions') }}</a>
      <a href="{{ url('/our-work') }}">{{ OryxContent::t('nav.work') }}</a>
      <a href="{{ url('/locations') }}">{{ OryxContent::t('nav.locations') }}</a>
      <a href="{{ url('/contact') }}">{{ OryxContent::t('nav.contact') }}</a>
    </nav>
    <div class="footer__divider" aria-hidden="true"></div>
    <p class="footer__copy">{!! OryxContent::t('footer.copyright', ['year' => date('Y')]) !!}</p>
    <a class="footer__top" href="#mainContent" aria-label="{{ OryxContent::t('footer.back_to_top') }}"><i class="bi bi-chevron-up"></i></a>
  </div>
</footer>
