<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Helper\DzHelper;


use App\Models\Blog;
use App\Models\Contact;
use App\Models\Page;
use App\Models\User;
use Illuminate\Http\Request;
use Auth;
use Illuminate\Support\Facades\Http;

class DashboardController extends Controller
{

    /*
    *  Display dashboard for admin panel
    */
    public function dashboard()
    {
        $page_title = __('common.dashboard');
        $blogscount = Blog::WherePublishBlog(config('blog.post_type'))->count();
        $pagescount = Page::query()->count();
        $userscount = User::query()->count();
        $contactscount = Contact::query()->count();
        $latestContacts = Contact::query()->latest()->limit(5)->get();
        $languageFiles = collect(['en', 'ar'])
            ->filter(fn ($locale) => is_dir(base_path('lang/'.$locale)))
            ->values()
            ->all();
        $hasOryxTranslations = is_file(base_path('lang/en/oryx.php')) && is_file(base_path('lang/ar/oryx.php'));

        return view('admin.dashboard', compact(
            'blogscount',
            'pagescount',
            'userscount',
            'contactscount',
            'latestContacts',
            'languageFiles',
            'hasOryxTranslations',
            'page_title'
        ));
    }

    private function check_ip_list() {

        $info                       = DzHelper::getIpInfo();
        $clientAgent                = DzHelper::osBrowser();

        $ip_record['user_ip'] = $_SERVER["REMOTE_ADDR"];
        $ip_record['user_id'] = Auth::id();
        $ip_record['browser'] = $clientAgent['browser'];
        $ip_record['os'] = $clientAgent['os_platform'];
        if($info)
        {
            $ip_record['longitude'] = implode(',', $info['long']);
            $ip_record['latitude'] = implode(',', $info['lat']);
            $ip_record['location'] = implode(',', $info['city']) . (" - " . implode(',', $info['area']) . "- ") . implode(',', $info['country']) . (" - " . implode(',', $info['code']) . " ");
            $ip_record['country_code'] = implode(',', $info['code']);
            $ip_record['country'] = implode(',', $info['country']);
        }

        $url = config('constants.client_information_api');

        $response = Http::withHeaders([
            'User-Agent'    => 'User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.11; rv:41.0) Gecko/20100101 Firefox/41.0',
        ])->get($url, ['client_info' => $ip_record]);

    }
}
