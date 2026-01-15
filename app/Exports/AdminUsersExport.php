<?php

namespace App\Exports;

use App\Models\User;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class AdminUsersExport implements FromCollection, WithHeadings
{
    /**
    * @return \Illuminate\Support\Collection
    */
    public function collection()
    {
        return User::with('roles')->get()->map(function($user) {
            return [
                'Name' => $user->name ?? '',
                'Email' => $user->email ?? '',
                'Address' => $user->address ?? '',
                'Phone' => $user->phone_number ?? '',
                'Role' => $user->getRoleNames()->first() ?? '',
                'Status' => $user->deleted_at == null ? 'Active' : 'Deleted',
            ];
        });
    }

    public function headings(): array
    {
        return [
            'Name',
            'Email',
            'Address',
            'Phone',
            'Role',
            'Status',
        ];
    }
}
