@extends('admin.layout.default')

@section('content')
<div class="container-fluid">
  <div class="row">
    <div class="col-12">
      <div class="card">
        <div class="card-header border-0 d-flex justify-content-between align-items-center">
          <div>
            <h4 class="card-title mb-1">Website Inquiries</h4>
            <p class="mb-0 text-muted fs-13">Messages submitted from the public contact form.</p>
          </div>
        </div>
        <div class="card-body">
          @if(session('success'))
            <div class="alert alert-success">{{ session('success') }}</div>
          @endif
          <div class="table-responsive">
            <table class="table table-hover align-middle">
              <thead>
                <tr>
                  <th>#</th>
                  <th>Name</th>
                  <th>Email</th>
                  <th>Phone</th>
                  <th>Received</th>
                  <th></th>
                </tr>
              </thead>
              <tbody>
                @forelse($contacts as $contact)
                  <tr>
                    <td>{{ $contact->id }}</td>
                    <td>{{ trim($contact->first_name.' '.$contact->last_name) }}</td>
                    <td><a href="mailto:{{ $contact->email }}">{{ $contact->email }}</a></td>
                    <td>{{ $contact->phone_number }}</td>
                    <td>{{ optional($contact->created_at)->format('Y-m-d H:i') }}</td>
                    <td class="text-end">
                      <a class="btn btn-sm btn-primary" href="{{ route('admin.contacts.show', $contact->id) }}">View</a>
                    </td>
                  </tr>
                @empty
                  <tr>
                    <td colspan="6" class="text-center text-muted py-4">No inquiries yet.</td>
                  </tr>
                @endforelse
              </tbody>
            </table>
          </div>
          {{ $contacts->links() }}
        </div>
      </div>
    </div>
  </div>
</div>
@endsection
