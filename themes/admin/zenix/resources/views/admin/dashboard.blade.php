{{-- Extends layout --}}
@extends('admin.layout.default')
{{-- Content --}}
@section('content')
<div class="container-fluid">
	<div class="row">
		<div class="col-xl-3 col-sm-6">
			<a href="{{ route('page.admin.index') }}" class="card card-coin text-decoration-none">
				<div class="card-body text-center py-4">
					<h2 class="text-black mb-2 font-w600">{{ $pagescount }}</h2>
					<p class="mb-0 text-muted">{{ __('common.pages') }}</p>
				</div>
			</a>
		</div>
		<div class="col-xl-3 col-sm-6">
			<a href="{{ route('blog.admin.index') }}" class="card card-coin text-decoration-none">
				<div class="card-body text-center py-4">
					<h2 class="text-black mb-2 font-w600">{{ $blogscount }}</h2>
					<p class="mb-0 text-muted">Insights</p>
				</div>
			</a>
		</div>
		<div class="col-xl-3 col-sm-6">
			<a href="{{ route('admin.contacts.index') }}" class="card card-coin text-decoration-none">
				<div class="card-body text-center py-4">
					<h2 class="text-black mb-2 font-w600">{{ $contactscount }}</h2>
					<p class="mb-0 text-muted">Inquiries</p>
				</div>
			</a>
		</div>
		<div class="col-xl-3 col-sm-6">
			<a href="{{ route('admin.users.index') }}" class="card card-coin text-decoration-none">
				<div class="card-body text-center py-4">
					<h2 class="text-black mb-2 font-w600">{{ $userscount }}</h2>
					<p class="mb-0 text-muted">{{ __('common.users') }}</p>
				</div>
			</a>
		</div>
	</div>

	<div class="row">
		<div class="col-xl-7">
			<div class="card">
				<div class="card-header border-0">
					<h4 class="card-title mb-0">Quick actions</h4>
				</div>
				<div class="card-body">
					<div class="d-flex flex-wrap gap-2">
						<a class="btn btn-primary" href="{{ route('page.admin.index') }}">Manage pages</a>
						<a class="btn btn-primary light" href="{{ route('blog.admin.create') }}">Add insight</a>
						<a class="btn btn-primary light" href="{{ route('admin.contacts.index') }}">View inquiries</a>
						<a class="btn btn-primary light" href="{{ route('admin.languages.index') }}">Translations (EN / AR)</a>
						<a class="btn btn-primary light" href="{{ url('/') }}" target="_blank" rel="noopener">Open website</a>
						@if(\Illuminate\Support\Facades\Route::has('admin.configurations.admin_prefix'))
							<a class="btn btn-primary light" href="{{ route('admin.configurations.admin_prefix', 'Site') }}">Site settings</a>
						@endif
					</div>
				</div>
			</div>
			<div class="card">
				<div class="card-header border-0">
					<h4 class="card-title mb-0">Languages & content translation</h4>
				</div>
				<div class="card-body">
					<p class="mb-3 text-muted">
						Manage English and Arabic website text from the translator.
						@if($hasOryxTranslations)
							ORYX content files are installed for
							<strong>{{ strtoupper(implode(' / ', $languageFiles)) }}</strong>.
						@endif
					</p>
					<a class="btn btn-primary" href="{{ route('admin.languages.index') }}">Open translations</a>
					<a class="btn btn-primary light" href="{{ url('/language?language=ar') }}" target="_blank" rel="noopener">Preview Arabic site</a>
					<a class="btn btn-primary light" href="{{ url('/language?language=en') }}" target="_blank" rel="noopener">Preview English site</a>
				</div>
			</div>
		</div>
		<div class="col-xl-5">
			<div class="card">
				<div class="card-header border-0 d-flex justify-content-between align-items-center">
					<h4 class="card-title mb-0">Latest inquiries</h4>
					<a href="{{ route('admin.contacts.index') }}" class="fs-13">View all</a>
				</div>
				<div class="card-body pt-0">
					@forelse($latestContacts as $contact)
						<div class="d-flex justify-content-between align-items-start border-bottom py-3">
							<div>
								<strong>{{ trim($contact->first_name.' '.$contact->last_name) }}</strong>
								<div class="fs-13 text-muted">{{ $contact->email }}</div>
							</div>
							<a class="btn btn-sm btn-light" href="{{ route('admin.contacts.show', $contact->id) }}">Open</a>
						</div>
					@empty
						<p class="text-muted mb-0 py-3">No inquiries yet.</p>
					@endforelse
				</div>
			</div>
		</div>
	</div>
</div>
@endsection
