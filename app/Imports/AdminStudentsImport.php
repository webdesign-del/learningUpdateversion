<?php

namespace App\Imports;

use App\Models\Student;
use App\Models\User;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use Illuminate\Support\Facades\Hash;

class AdminStudentsImport implements ToModel, WithHeadingRow
{
    /**
    * @param array $row
    *
    * @return \Illuminate\Database\Eloquent\Model|null
    */
    public function model(array $row)
    {
        if (empty($row['email'])) return null;

        // Skip if email or phone already exists
        if (User::where('email', $row['email'])
                ->orWhere('mobile_number', $row['phone'] ?? '')
                ->exists()) return null;

        $user = User::create([
            'name'          => trim(($row['first_name'] ?? '') . ' ' . ($row['last_name'] ?? '')),
            'email'         => $row['email'],
            'address'       => $row['address'] ?? '',
            'area_code'     => $row['area_code'] ?? '',
            'mobile_number' => $row['phone'] ?? '',
            'phone_number'  => $row['phone'] ?? '',
            'password'      => Hash::make('password123'),
            'role'          => 3, // Student role
        ]);

        // Send email with login details
        $body = "Welcome {$user->name},<br>Your login email: {$user->email}<br>Password: password123<br>Login URL: ".url('/login');
        $template = (object)[
            'subject' => 'Your Student Account Details',
            'body' => $body
        ];
        \Mail::to($user->email)->queue(new \App\Mail\SendMailToUser($template));

        // Send SMS with login details
        $smsBody = "Welcome {$user->name}, login: {$user->email}, password: password123, ".url('/login');
        dispatch(new \App\Jobs\SendRegistrationSmsJob($user->mobile_number, $smsBody));

        return Student::create([
            'user_id'     => $user->id,
            'first_name'  => $row['first_name'] ?? '',
            'last_name'   => $row['last_name'] ?? '',
            'address'     => $row['address'] ?? '',
            'phone_number'=> $row['phone'] ?? '',
            'gender'      => $row['gender'] ?? '',
            'status'      => (isset($row['status']) && strtolower($row['status']) == 'pending') ? 2 : 1,
        ]);
    }

}
