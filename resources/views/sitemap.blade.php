<?php echo '<?xml version="1.0" encoding="UTF-8"?>'; ?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>{{ url('/') }}</loc>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
  </url>
  @foreach($pages as $page)
    @if($page->slug !== 'home')
  <url>
    <loc>{{ url('/'.$page->slug) }}</loc>
    <lastmod>{{ optional($page->updated_at)->toAtomString() }}</lastmod>
    <changefreq>weekly</changefreq>
    <priority>0.8</priority>
  </url>
    @endif
  @endforeach
  @foreach($posts as $post)
  <url>
    <loc>{{ url('/'.$post->slug) }}</loc>
    <lastmod>{{ optional($post->updated_at ?: $post->publish_on)->toAtomString() }}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>{{ $post->post_type === 'blog' ? '0.6' : '0.7' }}</priority>
  </url>
  @endforeach
</urlset>
