<?php

namespace App\Imports;

use App\Models\User;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;
use Spatie\Permission\Models\Role;
use Illuminate\Support\Facades\Hash;

class AdminUsersImport implements ToModel, WithHeadingRow
{
    /**
    * @param array $row
    *
    * @return \Illuminate\Database\Eloquent\Model|null
    */
    public function model(array $row)
    {
        // Skip if no email
        if (empty($row['email'])) return null;
        // Skip if email or phone already exists
        if (User::whereIn('email', [$row['email']])
            ->orWhereIn('mobile_number', [$row['phone'] ?? ''])
            ->exists()) return null;

        $user = User::create([
            'name'         => $row['name'] ?? '',
            'email'        => $row['email'],
            'address'      => $row['address'] ?? '',
            'phone_number' => $row['phone'] ?? '',
            'area_code'    => $row['area_code'] ?? '',
            'role'         => 1,
            'password'     => Hash::make('password123'),
        ]);

        // Send email with login details
        $body = "Welcome {$user->name},<br>Your login email: {$user->email}<br>Password: password123<br>Login URL: ".url('/login');
        $template = (object)[
            'subject' => 'Your User Account Details',
            'body' => $body
        ];
        \Mail::to($user->email)->queue(new \App\Mail\SendMailToUser($template));

        // Send SMS with login details
        $smsBody = "Welcome {$user->name}, login: {$user->email}, password: password123, ".url('/login');
        dispatch(new \App\Jobs\SendRegistrationSmsJob($user->phone_number, $smsBody));

        // Assign role (default admin)
        $user->assignRole($row['role'] ?? 'admin');

        // Delete if status = deleted
        if (!empty($row['status']) && strtolower($row['status']) === 'deleted') {
            $user->delete();
        }

        return $user;
    }

}
