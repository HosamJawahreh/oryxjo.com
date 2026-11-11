<?php

namespace App\Console\Commands;

use App\Models\Blog;
use App\Models\BlogMeta;
use App\Models\BlogSeo;
use App\Models\Configuration;
use App\Models\Language;
use App\Models\Menu;
use App\Models\MenuItem;
use App\Models\Page;
use App\Models\PageMeta;
use App\Models\PageSeo;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class SeedOryxWebsite extends Command
{
    protected $signature = 'oryx:seed-website {--fresh-demo : Unpublish demo sample content only}';

    protected $description = 'Safely seed ORYX website pages, menus, settings, and content without wiping the database.';

    public function handle(): int
    {
        DB::transaction(function () {
            $this->seedSettings();
            $this->seedLanguages();
            $this->unpublishDemo();
            $pages = $this->seedPages();
            $this->seedMenus($pages);
            $this->seedServices();
            $this->seedProjects();
            $this->seedInsights();
        });

        $this->info('ORYX website content seeded successfully.');
        return self::SUCCESS;
    }

    private function seedSettings(): void
    {
        $settings = [
            'Site.title' => 'ORYX — Smart Business Solutions',
            'Site.tagline' => 'Technology Solutions for a Stronger Tomorrow',
            'Site.email' => 'info@oryxjo.com',
            'Site.contact' => '+962 7 7737 4759',
            'Site.copyright' => '© '.date('Y').' ORYX. All rights reserved.',
            'Site.biography' => 'PEOPLE | TECHNOLOGY | GROWTH',
            'Site.locale' => 'en',
            'Site.w3cms_locale' => 'en',
            'Site.direction' => 'ltr',
            'Reading.show_on_front' => 'Page',
            'Reading.home_page' => 'home',
            'Reading.blog_page' => 'insights',
            'Reading.multi_lang_theme' => '1',
            'Reading.lang_position' => 'Header',
            'Theme.select_theme' => 'frontend/oryx',
            'Theme.select_admin_theme' => 'admin/zenix',
            'Permalink.settings' => '/%slug%',
        ];

        foreach ($settings as $name => $value) {
            Configuration::query()->updateOrCreate(
                ['name' => $name],
                ['value' => $value, 'editable' => 1]
            );
        }

        $locale = Configuration::query()->where('name', 'Site.locale')->first();
        if ($locale) {
            $locale->params = 'en,ar';
            $locale->save();
        }
    }

    private function seedLanguages(): void
    {
        Language::query()->updateOrCreate(
            ['language_code' => 'en'],
            ['title' => 'English', 'country' => 'United States', 'country_code' => 'US', 'is_main' => '1', 'is_universal' => '1', 'is_regional' => '0']
        );
        Language::query()->updateOrCreate(
            ['language_code' => 'ar'],
            ['title' => 'Arabic', 'country' => 'Jordan', 'country_code' => 'JO', 'is_main' => '0', 'is_universal' => '1', 'is_regional' => '0']
        );
    }

    private function unpublishDemo(): void
    {
        Page::query()->whereIn('slug', ['sample-page'])->update(['status' => 0]);
        Blog::query()->whereIn('slug', ['hello-world', 'widgets', 'sidebars'])->update(['status' => 0]);
    }

    private function seedPages(): array
    {
        $defs = [
            ['title' => 'Home', 'slug' => 'home', 'excerpt' => 'Technology Solutions for a Stronger Tomorrow'],
            ['title' => 'About ORYX', 'slug' => 'about', 'excerpt' => 'People | Technology | Growth'],
            ['title' => 'Solutions & Services', 'slug' => 'solutions', 'excerpt' => 'End-to-end technology solutions'],
            ['title' => 'Cloud & Infrastructure', 'slug' => 'cloud-infrastructure', 'excerpt' => 'Secure, scalable IT infrastructure', 'template' => 'service'],
            ['title' => 'Telecom & Network Solutions', 'slug' => 'telecom-network', 'excerpt' => 'Reliable high-speed connectivity', 'template' => 'service'],
            ['title' => 'Cybersecurity & Digital Resilience', 'slug' => 'cybersecurity', 'excerpt' => 'Protect and ensure continuity', 'template' => 'service'],
            ['title' => 'Digital Transformation & Managed Services', 'slug' => 'digital-transformation', 'excerpt' => 'Modernize operations', 'template' => 'service'],
            ['title' => 'Technical Rollout, Installation & Integration', 'slug' => 'technical-rollout', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Technical Operations & Maintenance', 'slug' => 'technical-operations', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Supply & Logistics', 'slug' => 'supply-logistics', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Technical Acceptance & Quality Assurance', 'slug' => 'technical-acceptance', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Technical Design, Network Planning & Optimization', 'slug' => 'technical-design', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Environmental, Health & Safety', 'slug' => 'ehs', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Professional Consulting Services', 'slug' => 'professional-consulting', 'excerpt' => 'Draft service for owner review', 'template' => 'service', 'draft' => true],
            ['title' => 'Industries', 'slug' => 'industries', 'excerpt' => 'Government, telecom, and enterprise'],
            ['title' => 'Our Work', 'slug' => 'our-work', 'excerpt' => 'Real projects. Measurable impact.'],
            ['title' => 'Insights', 'slug' => 'insights', 'excerpt' => 'News and insights from ORYX'],
            ['title' => 'Our Locations', 'slug' => 'locations', 'excerpt' => 'Amman and Erbil'],
            ['title' => 'Contact Us', 'slug' => 'contact', 'excerpt' => 'Let’s build what’s next — together.'],
        ];

        $map = [];
        foreach ($defs as $i => $def) {
            $page = Page::query()->updateOrCreate(
                ['slug' => $def['slug']],
                [
                    'parent_id' => 0,
                    'user_id' => 1,
                    'title' => $def['title'],
                    'page_type' => 'Page',
                    'content' => '<!-- Managed by ORYX theme template: '.$def['slug'].' -->',
                    'excerpt' => $def['excerpt'],
                    'comment' => 0,
                    'status' => 1,
                    'visibility' => 'Pu',
                    'publish_on' => now(),
                    'order' => $i + 1,
                ]
            );

            PageSeo::query()->updateOrCreate(
                ['page_id' => $page->id],
                [
                    'page_title' => $def['title'].' | ORYX',
                    'meta_keywords' => 'ORYX, Smart Business Solutions, Amman, Jordan, technology',
                    'meta_descriptions' => $def['excerpt'],
                    'content_url' => url('/'.$def['slug']),
                ]
            );

            if (!empty($def['template'])) {
                PageMeta::query()->updateOrCreate(
                    ['page_id' => $page->id, 'title' => 'template'],
                    ['value' => $def['template']]
                );
            }
            if (!empty($def['draft'])) {
                PageMeta::query()->updateOrCreate(
                    ['page_id' => $page->id, 'title' => 'is_draft'],
                    ['value' => '1']
                );
            }

            $map[$def['slug']] = $page;
        }

        return $map;
    }

    private function seedMenus(array $pages): void
    {
        $primary = Menu::query()->updateOrCreate(
            ['slug' => 'primary-menu'],
            ['user_id' => 1, 'title' => 'Primary Menu', 'order' => 1]
        );
        $footer = Menu::query()->updateOrCreate(
            ['slug' => 'footer-menu'],
            ['user_id' => 1, 'title' => 'Footer Menu', 'order' => 2]
        );

        MenuItem::query()->whereIn('menu_id', [$primary->id, $footer->id])->delete();

        $primaryItems = [
            ['title' => 'Home', 'slug' => 'home'],
            ['title' => 'About', 'slug' => 'about'],
            ['title' => 'Solutions', 'slug' => 'solutions'],
            ['title' => 'Industries', 'slug' => 'industries'],
            ['title' => 'Our Work', 'slug' => 'our-work'],
            ['title' => 'Insights', 'slug' => 'insights'],
            ['title' => 'Locations', 'slug' => 'locations'],
            ['title' => 'Contact', 'slug' => 'contact'],
        ];

        foreach ($primaryItems as $i => $item) {
            if (!isset($pages[$item['slug']])) {
                continue;
            }
            MenuItem::query()->create([
                'parent_id' => 0,
                'menu_id' => $primary->id,
                'item_id' => $pages[$item['slug']]->id,
                'type' => 'Page',
                'title' => $item['title'],
                'attribute' => $item['title'],
                'link' => null,
                'menu_target' => 0,
                'order' => $i,
            ]);
        }

        foreach ([['About', 'about'], ['Solutions', 'solutions'], ['Our Work', 'our-work'], ['Locations', 'locations'], ['Contact', 'contact']] as $i => $item) {
            MenuItem::query()->create([
                'parent_id' => 0,
                'menu_id' => $footer->id,
                'item_id' => $pages[$item[1]]->id,
                'type' => 'Page',
                'title' => $item[0],
                'attribute' => $item[0],
                'link' => null,
                'menu_target' => 0,
                'order' => $i,
            ]);
        }

        $menuLocation = [
            'primary' => ['title' => 'Desktop Horizontal Menu', 'menu' => (string) $primary->id],
            'expanded' => ['title' => 'Desktop Expanded Menu', 'menu' => ''],
            'mobile' => ['title' => 'Mobile Menu', 'menu' => (string) $primary->id],
            'footer' => ['title' => 'Footer Menu', 'menu' => (string) $footer->id],
            'social' => ['title' => 'Social Menu', 'menu' => ''],
        ];

        Configuration::query()->updateOrCreate(
            ['name' => 'Site.menu_location'],
            ['value' => serialize($menuLocation), 'editable' => 0]
        );
    }

    private function seedServices(): void
    {
        $core = [
            ['Cloud & Infrastructure', 'cloud-infrastructure', false],
            ['Telecom & Network Solutions', 'telecom-network', false],
            ['Cybersecurity & Digital Resilience', 'cybersecurity', false],
            ['Digital Transformation & Managed Services', 'digital-transformation', false],
            ['Technical Rollout, Installation & Integration', 'technical-rollout', true],
            ['Technical Operations & Maintenance', 'technical-operations', true],
            ['Supply & Logistics', 'supply-logistics', true],
            ['Technical Acceptance & Quality Assurance', 'technical-acceptance', true],
            ['Technical Design, Network Planning & Optimization', 'technical-design', true],
            ['Environmental, Health & Safety', 'ehs', true],
            ['Professional Consulting Services', 'professional-consulting', true],
        ];

        foreach ($core as $i => [$title, $slug, $draft]) {
            $blog = Blog::query()->updateOrCreate(
                ['slug' => $slug, 'post_type' => 'service'],
                [
                    'user_id' => 1,
                    'title' => $title,
                    'content' => '<p>Editable service summary. Managed in W3CMS admin.</p>',
                    'excerpt' => $title,
                    'comment' => 0,
                    'status' => 1,
                    'visibility' => 'Pu',
                    'publish_on' => now()->subMinutes(count($core) - $i),
                ]
            );
            BlogMeta::query()->updateOrCreate(
                ['blog_id' => $blog->id, 'title' => 'is_draft'],
                ['value' => $draft ? '1' : '0']
            );
            BlogSeo::query()->updateOrCreate(
                ['blog_id' => $blog->id],
                [
                    'page_title' => $title.' | ORYX',
                    'meta_keywords' => 'ORYX, '.$title,
                    'meta_descriptions' => $title,
                ]
            );
        }
    }

    private function seedProjects(): void
    {
        $projects = [
            ['Network Infrastructure Modernization', 'network-infrastructure-modernization', 'Telecom'],
            ['Cloud Transformation Program', 'cloud-transformation-program', 'Government'],
            ['Managed IT Services and Support', 'managed-it-services', 'Enterprise'],
        ];

        foreach ($projects as $i => [$title, $slug, $tag]) {
            $blog = Blog::query()->updateOrCreate(
                ['slug' => $slug, 'post_type' => 'project'],
                [
                    'user_id' => 1,
                    'title' => $title,
                    'content' => '<p>Case study overview managed in W3CMS.</p>',
                    'excerpt' => $title,
                    'comment' => 0,
                    'status' => 1,
                    'visibility' => 'Pu',
                    'publish_on' => now()->subMinutes(10 - $i),
                ]
            );
            BlogMeta::query()->updateOrCreate(
                ['blog_id' => $blog->id, 'title' => 'industry_tag'],
                ['value' => $tag]
            );
        }
    }

    private function seedInsights(): void
    {
        $posts = [
            ['Building Resilient Cloud Foundations', 'building-resilient-cloud-foundations', 'Practical guidance for secure and scalable cloud adoption.'],
            ['Modernizing Telecom Networks for Reliability', 'modernizing-telecom-networks', 'How network modernization supports critical operations.'],
            ['Cyber Resilience for Growing Organizations', 'cyber-resilience-for-growing-organizations', 'Controls and practices that protect continuity.'],
        ];

        foreach ($posts as $i => [$title, $slug, $excerpt]) {
            Blog::query()->updateOrCreate(
                ['slug' => $slug, 'post_type' => 'blog'],
                [
                    'user_id' => 1,
                    'title' => $title,
                    'content' => '<p>'.$excerpt.'</p><p>This insight is editable from the W3CMS admin dashboard.</p>',
                    'excerpt' => $excerpt,
                    'comment' => 1,
                    'status' => 1,
                    'visibility' => 'Pu',
                    'publish_on' => now()->subDays($i + 1),
                ]
            );
        }
    }
}
