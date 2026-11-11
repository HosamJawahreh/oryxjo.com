@php
  use App\Helper\OryxContent;
  $locale = OryxContent::locale();
  $switchTo = $locale === 'ar' ? 'en' : 'ar';
  $switchLabel = $locale === 'ar' ? OryxContent::t('nav.switch_to_en') : OryxContent::t('nav.switch_to_ar');
  $arrow = $locale === 'ar' ? 'left' : 'right';
@endphp
<header class="site-header" id="siteHeader">
  <div class="container header-inner">
    <a class="brand" href="{{ url('/') }}" aria-label="{{ OryxContent::t('common.brand') }}">
      <img class="oryx-logo oryx-logo--header" src="{{ OryxContent::themeAsset('img/logo.svg') }}" alt="{{ OryxContent::t('common.brand') }}" width="240" height="72">
    </a>

    <nav class="main-nav d-none d-xl-flex" aria-label="{{ OryxContent::t('nav.primary') }}">
      <a class="main-nav__link" href="{{ url('/about') }}"><i class="bi bi-building" aria-hidden="true"></i><span>{{ OryxContent::t('nav.about') }}</span></a>
      <a class="main-nav__link" href="{{ url('/solutions') }}"><i class="bi bi-grid-1x2" aria-hidden="true"></i><span>{{ OryxContent::t('nav.solutions') }}</span></a>
      <a class="main-nav__link" href="{{ url('/industries') }}"><i class="bi bi-briefcase" aria-hidden="true"></i><span>{{ OryxContent::t('nav.industries') }}</span></a>
      <a class="main-nav__link" href="{{ url('/our-work') }}"><i class="bi bi-kanban" aria-hidden="true"></i><span>{{ OryxContent::t('nav.work') }}</span></a>
      <a class="main-nav__link" href="{{ url('/insights') }}"><i class="bi bi-lightbulb" aria-hidden="true"></i><span>{{ OryxContent::t('nav.insights') }}</span></a>
      <a class="main-nav__link" href="{{ url('/locations') }}"><i class="bi bi-geo-alt" aria-hidden="true"></i><span>{{ OryxContent::t('nav.locations') }}</span></a>
      <a class="main-nav__link" href="{{ url('/contact') }}"><i class="bi bi-chat-dots" aria-hidden="true"></i><span>{{ OryxContent::t('nav.contact') }}</span></a>
    </nav>

    <div class="header-actions d-none d-xl-flex align-items-center gap-3">
      <a class="lang-switch__btn" href="{{ route('language', ['language' => $switchTo]) }}" aria-label="{{ OryxContent::t('nav.language') }}">{{ $switchLabel }}</a>
      <a class="btn-oryx btn-oryx--header" href="{{ url('/contact') }}">{{ OryxContent::t('nav.get_in_touch') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
    </div>

    <button class="nav-toggle d-xl-none" type="button" data-bs-toggle="offcanvas" data-bs-target="#oryxMobileNav" aria-controls="oryxMobileNav" aria-label="{{ OryxContent::t('nav.open_menu') }}">
      <span></span><span></span><span></span>
    </button>
  </div>
</header>

<div class="offcanvas offcanvas-{{ $locale === 'ar' ? 'start' : 'end' }} mobile-nav" tabindex="-1" id="oryxMobileNav" aria-labelledby="oryxMobileNavLabel">
  <div class="offcanvas-header">
    <div class="mobile-nav__logo" id="oryxMobileNavLabel">
      <img class="oryx-logo" src="{{ OryxContent::themeAsset('img/logo-footer.svg') }}" alt="{{ OryxContent::t('common.brand') }}" width="168" height="50">
    </div>
    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas" aria-label="{{ OryxContent::t('nav.close_menu') }}"></button>
  </div>
  <div class="offcanvas-body">
    <nav class="mobile-nav__links">
      <a href="{{ url('/about') }}"><i class="bi bi-building" aria-hidden="true"></i>{{ OryxContent::t('nav.about') }}</a>
      <a href="{{ url('/solutions') }}"><i class="bi bi-grid-1x2" aria-hidden="true"></i>{{ OryxContent::t('nav.solutions') }}</a>
      <a href="{{ url('/industries') }}"><i class="bi bi-briefcase" aria-hidden="true"></i>{{ OryxContent::t('nav.industries') }}</a>
      <a href="{{ url('/our-work') }}"><i class="bi bi-kanban" aria-hidden="true"></i>{{ OryxContent::t('nav.work') }}</a>
      <a href="{{ url('/insights') }}"><i class="bi bi-lightbulb" aria-hidden="true"></i>{{ OryxContent::t('nav.insights') }}</a>
      <a href="{{ url('/locations') }}"><i class="bi bi-geo-alt" aria-hidden="true"></i>{{ OryxContent::t('nav.locations') }}</a>
      <a href="{{ url('/contact') }}"><i class="bi bi-chat-dots" aria-hidden="true"></i>{{ OryxContent::t('nav.contact') }}</a>
    </nav>
    <a class="btn-outline-oryx--light btn-outline-oryx w-100 text-center mt-3" href="{{ route('language', ['language' => $switchTo]) }}">{{ $switchLabel }}</a>
    <div class="mobile-nav__contact">
      <div><i class="bi bi-geo-alt-fill"></i>{{ OryxContent::t('hero.location') }}</div>
      <div><i class="bi bi-envelope-fill"></i>{{ OryxContent::email() }}</div>
      <div><i class="bi bi-telephone-fill"></i>{{ OryxContent::phone() }}</div>
    </div>
  </div>
</div>
