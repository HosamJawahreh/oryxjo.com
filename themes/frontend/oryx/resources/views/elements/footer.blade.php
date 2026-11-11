@php
  use App\Helper\OryxContent;
  $social = array_filter([
    'linkedin' => OryxContent::setting('Site.linkedin'),
    'facebook' => OryxContent::setting('Site.facebook'),
    'instagram' => OryxContent::setting('Site.instagram'),
    'youtube' => OryxContent::setting('Site.youtube'),
  ]);
@endphp
<footer class="site-footer">
  <div class="container footer__grid">
    <div class="footer__col footer__col--brand">
      <a class="footer__brand" href="{{ url('/') }}">
        <img class="oryx-logo" src="{{ OryxContent::themeAsset('img/logo-footer.svg') }}" alt="{{ OryxContent::t('common.brand') }}" width="220" height="66">
      </a>
    </div>

    <nav class="footer__col footer__col--nav" aria-label="{{ OryxContent::t('footer.nav_aria') }}">
      <p class="footer__label">{{ OryxContent::t('footer.explore') }}</p>
      <div class="footer__nav">
        <a href="{{ url('/about') }}"><i class="bi bi-building" aria-hidden="true"></i>{{ OryxContent::t('nav.about') }}</a>
        <a href="{{ url('/solutions') }}"><i class="bi bi-grid-1x2" aria-hidden="true"></i>{{ OryxContent::t('nav.solutions') }}</a>
        <a href="{{ url('/industries') }}"><i class="bi bi-briefcase" aria-hidden="true"></i>{{ OryxContent::t('nav.industries') }}</a>
        <a href="{{ url('/our-work') }}"><i class="bi bi-kanban" aria-hidden="true"></i>{{ OryxContent::t('nav.work') }}</a>
        <a href="{{ url('/insights') }}"><i class="bi bi-lightbulb" aria-hidden="true"></i>{{ OryxContent::t('nav.insights') }}</a>
        <a href="{{ url('/locations') }}"><i class="bi bi-geo-alt" aria-hidden="true"></i>{{ OryxContent::t('nav.locations') }}</a>
      </div>
    </nav>

    <div class="footer__col footer__col--contact">
      <p class="footer__label">{{ OryxContent::t('nav.contact') }}</p>
      <ul class="footer__contact">
        <li>
          <i class="bi bi-envelope-fill" aria-hidden="true"></i>
          <a href="mailto:{{ OryxContent::email() }}">{{ OryxContent::email() }}</a>
        </li>
        <li>
          <i class="bi bi-telephone-fill" aria-hidden="true"></i>
          <a href="tel:{{ preg_replace('/\s+/', '', OryxContent::phone()) }}">{{ OryxContent::phone() }}</a>
        </li>
        <li>
          <i class="bi bi-geo-alt-fill" aria-hidden="true"></i>
          <span>{{ OryxContent::t('hero.location') }}</span>
        </li>
      </ul>
      @if($social)
        <div class="footer__social">
          @foreach($social as $network => $url)
            <a href="{{ $url }}" target="_blank" rel="noopener noreferrer" aria-label="{{ ucfirst($network) }}"><i class="bi bi-{{ $network }}"></i></a>
          @endforeach
        </div>
      @endif
    </div>
  </div>

  <div class="footer__bottom">
    <div class="container footer__bottom-inner">
      <p class="footer__copy">{!! OryxContent::t('footer.copyright', ['year' => date('Y')]) !!}</p>
      <a class="footer__top" href="#mainContent" aria-label="{{ OryxContent::t('footer.back_to_top') }}"><i class="bi bi-chevron-up"></i></a>
    </div>
  </div>
</footer>
