<?php

namespace App\Exports;

use App\Models\Organization;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class AdminOrganizationsExport implements FromCollection, WithHeadings
{
    /**
    * @return \Illuminate\Support\Collection
    */
    public function collection()
    {
        return Organization::with(['country', 'state', 'user'])->get()->map(function($org) {
            return [
                'Name' => $org->name ?? '',
                'Phone Number' => $org->phone_number ?? '',
                'Country' => $org->country ? $org->country->country_name : '',
                'State' => $org->state ? $org->state->name : '',
                'Auto Content Approval' => $org->auto_content_approval == 1 ? 'Enable' : 'Disable',
                'Status' => $org->status == 1 ? 'Approved' : ($org->status == 2 ? 'Blocked' : ($org->status == 0 ? 'Pending' : 'Unknown')),
            ];
        });
    }

    public function headings(): array
    {
        return [
            'Name',
            'Phone Number',
            'Country',
            'State',
            'Auto Content Approval',
            'Status',
        ];
    }
}
