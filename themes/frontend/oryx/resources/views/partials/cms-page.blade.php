@extends('layout.default')

@section('content')
@php use App\Helper\OryxContent; @endphp

@include('partials.page-hero', [
  'eyebrow' => OryxContent::t('common.brand'),
  'title' => isset($page) ? OryxContent::pageField($page, 'title', $page->title ?? '') : ($pageTitle ?? OryxContent::t('common.brand')),
  'lead' => isset($page) ? OryxContent::pageField($page, 'excerpt', $page->excerpt ?? '') : null,
])

<section class="oryx-inner">
  <div class="container">
    <div class="oryx-inner__body" data-reveal>
      @if(!empty($page) && !empty($page->content))
        {!! HelpDesk::shortcodeContent($page->content) !!}
      @endif
    </div>
  </div>
</section>
@endsection
