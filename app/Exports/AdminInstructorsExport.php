<?php

namespace App\Exports;

use App\Models\Instructor;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class AdminInstructorsExport implements FromCollection, WithHeadings
{
    /**
    * @return \Illuminate\Support\Collection
    */
    public function collection()
    {
        return Instructor::with(['country', 'state', 'user'])->get()->map(function($inst) {
            return [
                'Name' => $inst->name ?? '',
                'Phone Number' => $inst->phone_number ?? '',
                'Country' => $inst->country ? $inst->country->country_name : '',
                'State' => $inst->state ? $inst->state->name : '',
                'Auto Content Approval' => $inst->auto_content_approval == 1 ? 'Enable' : 'Disable',
                'Status' => $inst->status == 1 ? 'Approved' : ($inst->status == 2 ? 'Blocked' : ($inst->status == 0 ? 'Pending' : 'Unknown')),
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
