<?php

namespace App\Imports;

use App\Models\Organization;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;

class AdminOrganizationsImport implements ToModel, WithHeadingRow
{
    /**
    * @param array $row
    *
    * @return \Illuminate\Database\Eloquent\Model|null
    */
    public function model(array $row)
    {
        // Skip if email is missing or already taken
        if (empty($row['email']) || User::where('email', $row['email'])->exists()) {
            return null;
        }
    
        // Skip if phone exists
        if (!empty($row['phone']) && User::where('mobile_number', $row['phone'])->exists()) {
            return null;
        }
    
        $fullName = trim(($row['first_name'] ?? '') . ' ' . ($row['last_name'] ?? ''));
        $user = User::create([
            'name'          => $fullName,
            'email'         => $row['email'],
            'address'       => $row['address'] ?? '',
            'area_code'     => $row['area_code'] ?? '',
            'mobile_number' => $row['phone'] ?? '',
            'phone_number'  => $row['phone'] ?? '',
            'password'      => Hash::make('password123'),
            'role'          => defined('USER_ROLE_ORGANIZATION') ? USER_ROLE_ORGANIZATION : 4,
        ]);

        // Send email with login details
        $body = "Welcome {$user->name},<br>Your login email: {$user->email}<br>Password: password123<br>Login URL: ".url('/login');
        $template = (object)[
            'subject' => 'Your Organization Account Details',
            'body' => $body
        ];
        \Mail::to($user->email)->queue(new \App\Mail\SendMailToUser($template));

        // Send SMS with login details
        $smsBody = "Welcome {$user->name}, login: {$user->email}, password: password123, ".url('/login');
        dispatch(new \App\Jobs\SendRegistrationSmsJob($user->mobile_number, $smsBody));
    
        // Slug generation
        $slugBase = function_exists('getSlug') ? getSlug($fullName) : str_slug($fullName);
        $slug = Organization::where('slug', $slugBase)->exists()
            ? $slugBase . '-' . rand(100000, 999999)
            : $slugBase;
    
        return Organization::create([
            'user_id'            => $user->id,
            'first_name'         => $row['first_name'] ?? '',
            'last_name'          => $row['last_name'] ?? '',
            'address'            => $row['address'] ?? '',
            'professional_title' => $row['professional_title'] ?? '',
            'phone_number'       => $row['phone'] ?? '',
            'slug'               => $slug,
            'country_id'         => $row['country_id'] ?? null,
            'state_id'           => $row['state_id'] ?? null,
            'city_id'            => $row['city_id'] ?? null,
            'gender'             => $row['gender'] ?? '',
            'about_me'           => $row['about_me'] ?? '',
            'postal_code'        => $row['postal_code'] ?? '',
            'status'             => match (strtolower($row['status'] ?? '')) {
                'pending' => 0,
                'blocked' => 2,
                default   => 1,
            },
        ]);
    }
    
} 