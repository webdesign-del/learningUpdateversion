<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\SmsTemplate;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Auth;
use App\Models\User;
use App\Models\Student;
use App\Models\Instructor;
use App\Http\Services\ExotelSmsService;

class SmsTemplateController extends Controller
{
    public function index()
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $data['title'] = 'SMS Template';
        $data['sms_templates'] = SmsTemplate::orderBy('id', 'DESC')->paginate(25);
        $data['navSmsActiveClass'] = 'mm-active';
        $data['navSmsParentShowClass'] = 'mm-show';
        $data['subNavSmsTemplateActiveClass'] = 'mm-active';
        return view('admin.smsTemplate.index', $data);
    }

    public function create()
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $data['title'] = 'Add SMS Template';
        $data['navSmsActiveClass'] = 'mm-active';
        $data['navSmsParentShowClass'] = 'mm-show';
        $data['subNavSmsTemplateActiveClass'] = 'mm-active';
        return view('admin.smsTemplate.create', $data);
    }

    public function store(Request $request)
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $request->validate([
            'name' => 'required|max:255',
            'body' => 'required',
        ]);
        SmsTemplate::create($request->only(['name', 'body', 'status']));
        toastr()->success('Successfully saved');
        return redirect()->route('sms-template.index');
    }

    public function edit($uuid)
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $data['title'] = 'Edit SMS Template';
        $data['navSmsActiveClass'] = 'mm-active';
        $data['navSmsParentShowClass'] = 'mm-show';
        $data['subNavSmsTemplateActiveClass'] = 'mm-active';
        $data['template'] = SmsTemplate::where('uuid', $uuid)->firstOrFail();
        return view('admin.smsTemplate.edit', $data);
    }

    public function update(Request $request, $uuid)
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $request->validate([
            'name' => 'required|max:255',
            'body' => 'required',
        ]);
        $template = SmsTemplate::where('uuid', $uuid)->firstOrFail();
        $template->update($request->only(['name', 'body', 'status']));
        toastr()->success('Successfully saved');
        return redirect()->route('sms-template.index');
    }

    public function delete($uuid)
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $template = SmsTemplate::where('uuid', $uuid)->firstOrFail();
        $template->delete();
        return response()->json(['success' => true]);
    }

    public function sendSms()
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $data['title'] = 'Send SMS';
        $data['sms_templates'] = \App\Models\SmsTemplate::where('status', 1)->get();
        $data['navSmsActiveClass'] = 'mm-active';
        $data['navSmsParentShowClass'] = 'mm-show';
        $data['subNavSendSmsActiveClass'] = 'mm-active';
        return view('admin.smsTemplate.send-sms', $data);
    }

    public function sendSmsToUser(Request $request)
    {
        if (!Auth::user()->can('user_management')) {
            abort('403');
        }
        $request->validate([
            'sms_template_id' => 'required|exists:sms_templates,id',
            'recipient_type' => 'required',
            'mobile_list' => 'required_if:recipient_type,from_csv|file|mimes:csv,txt',
        ]);
        $template = \App\Models\SmsTemplate::findOrFail($request->sms_template_id);
        $body = $template->body;
        $recipients = [];
        if ($request->recipient_type === 'all_users') {
            $recipients = User::whereNotNull('mobile_number')->pluck('mobile_number')->toArray();
        } elseif ($request->recipient_type === 'all_students') {
            $recipients = Student::whereNotNull('phone_number')->pluck('phone_number')->toArray();
        } elseif ($request->recipient_type === 'all_instructors') {
            $recipients = Instructor::whereNotNull('phone_number')->pluck('phone_number')->toArray();
        } elseif ($request->recipient_type === 'from_csv') {
            $recipients = $this->parseCsvMobiles($request->file('mobile_list'));
        }
        $recipients = array_filter(array_unique($recipients));
        $smsService = new ExotelSmsService();
        $success = 0;
        $fail = 0;
        foreach ($recipients as $to) {
            if ($smsService->sendSms($to, $body)) {
                $success++;
            } else {
                $fail++;
            }
        }
        toastr()->success("SMS sent: $success, Failed: $fail");
        return redirect()->back();
    }

    private function parseCsvMobiles($file)
    {
        $mobiles = [];
        if (($handle = fopen($file->getRealPath(), 'r')) !== false) {
            while (($data = fgetcsv($handle, 1000, ',')) !== false) {
                foreach ($data as $mobile) {
                    $mobiles[] = trim($mobile);
                }
            }
            fclose($handle);
        }
        return $mobiles;
    }
} 