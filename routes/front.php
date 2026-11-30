<?php

use App\Helper\DzHelper;
use App\Http\Controllers\Admin\ConfigurationsController;
use App\Http\Controllers\Front\SitemapController;
use App\Models\Configuration;

Route::get('/sitemap.xml', [SitemapController::class, 'index'])->name('sitemap');

Route::post('/configurations/make-slug', [ConfigurationsController::class, 'make_slug'])->name('configurations.make_slug');
Route::post('/configurations/upload-files', [ConfigurationsController::class, 'upload_files'])->name('configurations.upload_files');
Route::post('/configurations/remove-file', [ConfigurationsController::class, 'remove_file'])->name('configurations.remove_files');
Route::match(['get','post'],'/ckeditor/uploads', [ConfigurationsController::class, 'ckeditor_uploads']);


/* ------ Routes for Frontend ----- */
Route::middleware(['theme','DzFrontLangMiddleware'])->controller(HomeController::class)->group(function () {
	
	Route::match(['get', 'post'], '/language', 'themelanguage')->name('language');
	Route::post('/comment/store', 'comment_store')->name('home.comments.store');

	// Explicit homepage — required so "/" loads Reading.home_page (slug: home)
	Route::get('/', 'index')->name('home');

	try {
		if(Schema::hasTable('configurations'))
		{
			$permalink		= Configuration::getConfig('Permalink.settings');
			$rewritereplace = config('menu.permalink_structure_rewritecode');
			$rewritecode 	= config('menu.permalink_structure');
			$link 			= str_replace( $rewritecode, $rewritereplace, $permalink );

			if(empty($link) || Str::contains(URL::current(), 'install'))
			{
				$link = '/';
			}

		    // Pretty page URLs: /about, /solutions, /contact, etc.
		    $pageLink = '/{slug}';

		    Route::get('/category/{slug?}', 'category')->name('permalink.category_action');
			Route::get('/author/{name?}', 'author')->name('permalink.author_action');
			Route::get('/tag/{slug?}', 'tag')->name('permalink.blogtag_action');
			Route::get('/search', 'search')->name('permalink.search');
			Route::get('/{year}/{month?}', 'archive')->name('permalink.archive_action')->where(['year' => '[0-9]{4}+','month' => '[0-9]|[0-9]{2}']);
			Route::post('/contact/submit', 'contact')->name('front.contact');
		
			Route::get('/blog', 'blogslist');
			Route::post('/ajax-get-data', 'ajax_get_data')->name('front.ajax_get_data');
		   	Route::match(['get','post'],$pageLink, 'detail')->name('permalink.page_action')->where('slug', '^(?!home$).+');
	   		// Route::match(['get','post'],$link, 'detail')->name('permalink.action');
	   		
	   		try {
	   			$postTypes = DzHelper::get_post_types()->pluck('slug')->filter()->values()->toArray();
				$regex = !empty($postTypes) ? implode('|', $postTypes) : '___invalid___';
		   		if (!empty($link) && $link !== '/') {
		   			Route::match(['get','post'],'/{post_type?}'.$link, 'detail')->name('permalink.action')->where('post_type', $regex);
		   		}
	   		} catch (\Throwable $e) {
	   			// CPT route registration is optional; do not break public pages.
	   		}

		}
	} catch (Exception $e) {
		
	}

});
