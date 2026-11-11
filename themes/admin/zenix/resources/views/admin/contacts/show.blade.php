@extends('admin.layout.default')

@section('content')
<div class="container-fluid">
  <div class="row">
    <div class="col-xl-8">
      <div class="card">
        <div class="card-header border-0 d-flex justify-content-between align-items-center">
          <h4 class="card-title mb-0">Inquiry #{{ $contact->id }}</h4>
          <a href="{{ route('admin.contacts.index') }}" class="btn btn-sm btn-light">Back</a>
        </div>
        <div class="card-body">
          <dl class="row mb-0">
            <dt class="col-sm-3">Name</dt>
            <dd class="col-sm-9">{{ trim($contact->first_name.' '.$contact->last_name) }}</dd>
            <dt class="col-sm-3">Email</dt>
            <dd class="col-sm-9"><a href="mailto:{{ $contact->email }}">{{ $contact->email }}</a></dd>
            <dt class="col-sm-3">Phone</dt>
            <dd class="col-sm-9"><a href="tel:{{ preg_replace('/\s+/', '', (string) $contact->phone_number) }}">{{ $contact->phone_number }}</a></dd>
            <dt class="col-sm-3">Received</dt>
            <dd class="col-sm-9">{{ optional($contact->created_at)->format('Y-m-d H:i') }}</dd>
            <dt class="col-sm-3">Message</dt>
            <dd class="col-sm-9"><div class="p-3 bg-light rounded">{{ $contact->message }}</div></dd>
          </dl>
          <div class="mt-4">
            <a class="btn btn-danger btn-sm" href="{{ route('admin.contacts.delete', $contact->id) }}" onclick="return confirm('Delete this inquiry?')">Delete</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
@endsection
