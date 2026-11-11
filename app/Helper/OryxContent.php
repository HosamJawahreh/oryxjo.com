<?php

namespace App\Helper;

use App\Models\Blog;
use App\Models\Configuration;
use App\Models\Page;
use App\Models\PageMeta;
use Illuminate\Support\Facades\Cache;

class OryxContent
{
    public static function locale(): string
    {
        $locale = app()->getLocale();
        return in_array($locale, ['en', 'ar'], true) ? $locale : 'en';
    }

    public static function isRtl(): bool
    {
        return self::locale() === 'ar';
    }

    public static function t(string $key, array $replace = []): string
    {
        $line = __('oryx.'.$key, $replace);
        return $line === 'oryx.'.$key ? $key : $line;
    }

    public static function pageField(Page $page, string $field, ?string $fallback = null): string
    {
        $locale = self::locale();
        if ($locale === 'ar') {
            $meta = optional($page->page_metas)->firstWhere('title', $field.'_ar');
            if ($meta && filled($meta->value)) {
                return (string) $meta->value;
            }
        }

        $value = $page->{$field} ?? null;
        if (filled($value)) {
            return (string) $value;
        }

        return (string) ($fallback ?? '');
    }

    public static function setting(string $name, ?string $default = null): ?string
    {
        $row = Configuration::query()->where('name', $name)->value('value');
        return filled($row) ? (string) $row : $default;
    }

    public static function phone(): string
    {
        return self::setting('Site.contact', '+962 7 7737 4759') ?: '+962 7 7737 4759';
    }

    public static function email(): string
    {
        return self::setting('Site.email', 'info@oryxjo.com') ?: 'info@oryxjo.com';
    }

    public static function themeAsset(string $path): string
    {
        return asset('themes/frontend/oryx/'.ltrim($path, '/'));
    }

    public static function services(bool $coreOnly = false)
    {
        $query = Blog::query()
            ->where('post_type', 'service')
            ->where('status', 1)
            ->where('visibility', 'Pu')
            ->with('blog_meta')
            ->orderBy('id');

        $items = $query->get();

        if ($coreOnly) {
            return $items->filter(function ($item) {
                $draft = optional($item->blog_meta->firstWhere('title', 'is_draft'))->value;
                return $draft !== '1';
            })->values();
        }

        return $items;
    }

    public static function projects()
    {
        return Blog::query()
            ->where('post_type', 'project')
            ->where('status', 1)
            ->where('visibility', 'Pu')
            ->with('blog_meta')
            ->orderBy('id')
            ->get();
    }

    public static function insights(int $limit = 6)
    {
        return Blog::query()
            ->where('post_type', 'blog')
            ->where('status', 1)
            ->where('visibility', 'Pu')
            ->with('blog_meta', 'blog_categories')
            ->latest('publish_on')
            ->limit($limit)
            ->get();
    }

    public static function meta(Blog|Page $model, string $key, ?string $default = null): ?string
    {
        if ($model instanceof Page) {
            $row = optional($model->page_metas)->firstWhere('title', $key);
        } else {
            $row = optional($model->blog_meta)->firstWhere('title', $key);
        }

        $locale = self::locale();
        if ($locale === 'ar') {
            $arKey = $key.'_ar';
            if ($model instanceof Page) {
                $ar = optional($model->page_metas)->firstWhere('title', $arKey);
            } else {
                $ar = optional($model->blog_meta)->firstWhere('title', $arKey);
            }
            if ($ar && filled($ar->value)) {
                return (string) $ar->value;
            }
        }

        return $row && filled($row->value) ? (string) $row->value : $default;
    }

    public static function switchUrl(): string
    {
        $target = self::locale() === 'ar' ? 'en' : 'ar';
        return route('language', ['language' => $target]);
    }
}
