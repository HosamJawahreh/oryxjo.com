@extends('layout.default')

@section('content')
@php
  use App\Helper\OryxContent;
  use Illuminate\Support\Facades\Lang;

  $locale = OryxContent::locale();
  $arrow = $locale === 'ar' ? 'left' : 'right';
  $slug = optional($page)->slug ?? '';

  $serviceKey = 'services.'.$slug;
  $solutionKey = 'solutions.items.'.$slug;

  $hasService = Lang::has('oryx.'.$serviceKey.'.title');
  $hasSolution = Lang::has('oryx.'.$solutionKey.'.title');

  $title = $hasService
    ? OryxContent::t($serviceKey.'.title')
    : ($hasSolution ? OryxContent::t($solutionKey.'.title') : OryxContent::pageField($page, 'title', $page->title ?? ''));

  $summary = $hasService
    ? OryxContent::t($serviceKey.'.summary')
    : ($hasSolution ? OryxContent::t($solutionKey.'.summary') : (string) ($page->excerpt ?? ''));

  $description = $hasService && Lang::has('oryx.'.$serviceKey.'.description')
    ? OryxContent::t($serviceKey.'.description')
    : null;

  $draftNote = null;
  if ($hasService && Lang::has('oryx.'.$serviceKey.'.draft_note')) {
    $note = OryxContent::t($serviceKey.'.draft_note');
    if ($note && $note !== $serviceKey.'.draft_note' && strtolower($note) !== 'null') {
      $draftNote = $note;
    }
  }

  $capabilities = Lang::get('oryx.'.$serviceKey.'.capabilities');
  if (!is_array($capabilities)) {
    $capabilities = Lang::get('oryx.'.$solutionKey.'.capabilities');
  }
  if (!is_array($capabilities)) {
    $capabilities = [];
  }

  $eyebrow = $hasSolution ? OryxContent::t('solutions.eyebrow') : OryxContent::t('nav.services');
@endphp

@include('partials.page-hero', [
  'eyebrow' => $eyebrow,
  'title' => $title,
  'lead' => $summary,
])

<section class="oryx-inner">
  <div class="container">
    <div class="row g-4 g-xl-5">
      <div class="col-12 col-lg-8" data-reveal>
        @if($draftNote)
          <div class="service-tile__meta mb-3">
            <span class="draft-badge">{{ OryxContent::t('draft.label') }}</span>
          </div>
          <p class="draft-note">{{ $draftNote }}</p>
        @endif

        @if($description)
          <div class="oryx-inner__body">
            <p>{{ $description }}</p>
          </div>
        @elseif(!empty($page->content))
          <div class="oryx-inner__body">
            {!! HelpDesk::shortcodeContent($page->content) !!}
          </div>
        @endif

        @if(!empty($capabilities))
          <h2 class="section-title mt-4">{{ OryxContent::t('common.learn_more') }}</h2>
          <ul class="capability-list">
            @foreach($capabilities as $capability)
              <li><i class="bi bi-check-circle-fill" aria-hidden="true"></i><span>{{ is_array($capability) ? ($capability['title'] ?? reset($capability)) : $capability }}</span></li>
            @endforeach
          </ul>
        @endif
      </div>

      <div class="col-12 col-lg-4" data-reveal>
        <aside class="service-tile">
          <h3>{{ OryxContent::t('contact.eyebrow') }}</h3>
          <p>{{ OryxContent::t('contact.lead') }}</p>
          <a class="btn-oryx mt-3" href="{{ url('/contact') }}">{{ OryxContent::t('common.get_in_touch') }} <i class="bi bi-arrow-{{ $arrow }}"></i></a>
        </aside>
      </div>
    </div>
  </div>
</section>
@endsection
