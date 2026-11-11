@php
  use App\Helper\OryxContent;
  use Illuminate\Support\Facades\Lang;
  use Illuminate\Support\Facades\View;

  $slug = optional($page)->slug;
  $viewData = array_filter([
    'page' => $page ?? null,
    'blog' => $blog ?? null,
    'status' => $status ?? null,
    'comments' => $comments ?? null,
    'seoMeta' => $seoMeta ?? null,
    'pageSeo' => $pageSeo ?? null,
    'pageMeta' => $pageMeta ?? null,
    'total_comments' => $total_comments ?? null,
    'pageTitle' => $pageTitle ?? null,
  ], static fn ($value) => !is_null($value));

  $template = isset($page) ? OryxContent::meta($page, 'template') : null;
  $isServiceTemplate = $template === 'service'
    || ($slug && (
      Lang::has('oryx.services.'.$slug.'.title')
      || Lang::has('oryx.solutions.items.'.$slug.'.title')
    ));

  if ($slug && View::exists('pages.'.$slug)) {
    echo view('pages.'.$slug, $viewData)->render();
  } elseif (isset($page) && $isServiceTemplate && View::exists('pages.service')) {
    echo view('pages.service', $viewData)->render();
  } else {
    echo view('partials.cms-page', $viewData)->render();
  }
@endphp
