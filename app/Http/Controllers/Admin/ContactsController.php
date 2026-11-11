<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Contact;
use Illuminate\Http\Request;

class ContactsController extends Controller
{
    public function index(Request $request)
    {
        $page_title = __('Inquiries');
        $contacts = Contact::query()
            ->latest()
            ->paginate(20);

        return view('admin.contacts.index', compact('contacts', 'page_title'));
    }

    public function show($id)
    {
        $page_title = __('Inquiry details');
        $contact = Contact::findOrFail($id);

        return view('admin.contacts.show', compact('contact', 'page_title'));
    }

    public function destroy($id)
    {
        $contact = Contact::findOrFail($id);
        $contact->delete();

        return redirect()
            ->route('admin.contacts.index')
            ->with('success', __('Inquiry deleted.'));
    }
}
