<?php

namespace App\Exports;

use App\Models\Student;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class AdminStudentsExport implements FromCollection, WithHeadings
{
    /**
    * @return \Illuminate\Support\Collection
    */
    public function collection()
    {
        return Student::with(['user', 'country'])->get()->map(function($student) {
            $user = $student->user;
            return [
                'Name' => $user->name ?? '',
                'Email' => $user->email ?? '',
                'Phone' => $student->phone_number ?? ($user->mobile_number ?? ''),
                'Country' => $student->country ? $student->country->country_name : '',
                'Address' => $student->address ?? '',
                'Total Course Enroll' => $user ? $user->enrollments()->count() : 0,
                'Status' => $student->status == 1 ? 'Approved' : ($student->status == 2 ? 'Blocked' : 'Unknown'),
            ];
        });
    }

    public function headings(): array
    {
        return [
            'Name',
            'Email',
            'Phone',
            'Country',
            'Address',
            'Total Course Enroll',
            'Status',
        ];
    }
}
