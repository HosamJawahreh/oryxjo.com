@php
    $current_user   = auth()->user();
    $user_name      = isset($current_user->full_name) ? $current_user->full_name : '';
    $user_email     = isset($current_user->email) ? $current_user->email : '';
    $userImg        = HelpDesk::user_img($current_user->profile);
@endphp

<div class="deznav">
    <div class="deznav-scroll">
        <div class="main-profile">
            <div class="image-bx">
                <img src="{{ $userImg }}" alt="{{ __('common.user_profile') }}">
                <a href="{!! route('admin.users.profile') !!}"><i class="fa fa-cog" aria-hidden="true"></i></a>
            </div>
            <h5 class="name"><span class="font-w400">{{ __('common.hello') }},</span> {{ $user_name }}</h5>
            <p class="email">{{ $user_email }}</p>
        </div>
        <ul class="metismenu" id="menu">

            <li class="{{ request()->is('admin') || request()->is('admin/dashboard') ? 'mm-active' : '' }}">
                <a href="{{ url('/admin') }}" class="ai-icon">
                    <i class="icon-house"></i>
                    <span class="nav-text">{{ __('common.dashboard') }}</span>
                </a>
            </li>

            <li class="nav-label">Website</li>

            @canany(['Controllers > PagesController > admin_index', 'Controllers > PagesController > admin_create'])
            <li>
                <a class="has-arrow ai-icon" href="javascript:void()" aria-expanded="false">
                    <i class="icon-book-text"></i>
                    <span class="nav-text">{{ __('common.pages') }}</span>
                </a>
                <ul aria-expanded="false">
                    @can('Controllers > PagesController > admin_index')
                        <li><a href="{{ route('page.admin.index') }}">{{ __('common.all_pages') }}</a></li>
                    @endcan
                    @can('Controllers > PagesController > admin_create')
                        <li><a href="{{ route('page.admin.create') }}">{{ __('common.add_new_page') }}</a></li>
                    @endcan
                </ul>
            </li>
            @endcanany

            @canany(['Controllers > BlogsController > admin_index', 'Controllers > BlogsController > admin_create'])
            <li>
                <a class="has-arrow ai-icon" href="javascript:void()" aria-expanded="false">
                    <i class="icon-pin"></i>
                    <span class="nav-text">Insights</span>
                </a>
                <ul aria-expanded="false">
                    @can('Controllers > BlogsController > admin_index')
                        <li><a href="{{ route('blog.admin.index') }}">All insights</a></li>
                    @endcan
                    @can('Controllers > BlogsController > admin_create')
                        <li><a href="{{ route('blog.admin.create') }}">{{ __('common.add_new') }}</a></li>
                    @endcan
                </ul>
            </li>
            @endcanany

            <li class="{{ request()->is('admin/contacts*') ? 'mm-active' : '' }}">
                <a href="{{ route('admin.contacts.index') }}" class="ai-icon">
                    <i class="icon-message-square-text"></i>
                    <span class="nav-text">Inquiries</span>
                </a>
            </li>

            <li class="{{ request()->is('admin/languages*') ? 'mm-active' : '' }}">
                <a href="{{ route('admin.languages.index') }}" class="ai-icon">
                    <i class="icon-languages"></i>
                    <span class="nav-text">Languages & Translations</span>
                </a>
            </li>

            @if(Module::collections()->has('W3CPT'))
                {!! CptHelper::register_nav_menus() !!}
            @endif

            <li class="nav-label">{{ __('common.admin') }}</li>

            @canany(['Controllers > UsersController > index', 'Controllers > UsersController > create'])
            <li>
                <a class="has-arrow ai-icon" href="javascript:void()" aria-expanded="false">
                    <i class="icon-circle-user-round"></i>
                    <span class="nav-text">{{ __('common.users') }}</span>
                </a>
                <ul aria-expanded="false">
                    @can('Controllers > UsersController > index')
                    <li><a href="{{ route('admin.users.index') }}">{{ __('common.all_users') }}</a></li>
                    @endcan
                    @can('Controllers > UsersController > create')
                    <li><a href="{{ route('admin.users.create') }}">{{ __('common.add_user') }}</a></li>
                    @endcan
                </ul>
            </li>
            @endcanany

            @php
                $configuration_menu = HelpDesk::configuration_menu();
            @endphp

            @if(!empty($configuration_menu))
                <li>
                    <a class="has-arrow ai-icon" href="javascript:void()" aria-expanded="false">
                        <i class="icon-settings"></i>
                        <span class="nav-text">Settings</span>
                    </a>
                    <ul aria-expanded="false">
                        @foreach($configuration_menu as $config_menu)
                            <li>
                                <a href="{{ route('admin.configurations.admin_prefix',$config_menu) }}">{{ DzHelper::admin_lang($config_menu) }}</a>
                            </li>
                        @endforeach
                    </ul>
                </li>
            @endif

            @canany(['Controllers > MenusController > admin_index', 'Controllers > ThemesController > index'])
            <li>
                <a class="has-arrow ai-icon" href="javascript:void()" aria-expanded="false">
                    <i class="icon-pencil-line"></i>
                    <span class="nav-text">{{ __('common.appearance') }}</span>
                </a>
                <ul aria-expanded="false">
                    @can('Controllers > MenusController > admin_index')
                    <li><a href="{{ route('menu.admin.admin_index') }}">{{ __('common.menus') }}</a></li>
                    @endcan
                    @if(Module::collections()->has('W3Options'))
                        <li>
                            <a href="{{ route('w3options.admin.theme-options') }}">{{ __('common.theme_options') }}</a>
                        </li>
                    @endif
                </ul>
            </li>
            @endcanany

        </ul>
        <div class="copyright">
            <p class="fs-12">ORYX Admin</p>
        </div>
    </div>
</div>
