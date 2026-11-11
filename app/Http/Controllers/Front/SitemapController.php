<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use App\Models\Blog;
use App\Models\Page;
use Illuminate\Http\Response;

class SitemapController extends Controller
{
    public function index(): Response
    {
        $pages = Page::query()
            ->wherePublishPage()
            ->where('visibility', 'Pu')
            ->where('status', 1)
            ->orderBy('id')
            ->get(['slug', 'updated_at']);

        $posts = Blog::query()
            ->where('status', 1)
            ->where('visibility', 'Pu')
            ->whereIn('post_type', ['blog', 'service', 'project'])
            ->orderByDesc('publish_on')
            ->get(['slug', 'post_type', 'updated_at', 'publish_on']);

        $content = view('sitemap', compact('pages', 'posts'))->render();

        return response($content, 200)->header('Content-Type', 'application/xml');
    }
}
