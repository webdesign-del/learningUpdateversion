<?php

namespace App\Jobs;

use App\Http\Services\ExotelSmsService;
use App\Models\Course;
use App\Models\User;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;

class SendCourseCreatedSmsJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    protected $course;
    protected $studentIds;

    /**
     * Create a new job instance.
     *
     * @param Course $course
     * @param array $studentIds
     * @return void
     */
    public function __construct(Course $course, array $studentIds = [])
    {
        $this->course = $course;
        $this->studentIds = $studentIds;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle()
    {
        $smsService = new ExotelSmsService();
        $courseLink = route('course-details', $this->course->slug);
        
        // Create a shorter SMS message (SMS has character limits)
        $smsBody = "New course: {$this->course->title} by {$this->course->user->name}. View: {$courseLink}";

        // If specific student IDs are provided, send to those students only
        if (!empty($this->studentIds)) {
            $students = User::whereIn('id', $this->studentIds)
                ->where('role', 3)
                ->where(function($query) {
                    $query->whereNotNull('phone_number')
                          ->orWhereNotNull('mobile_number');
                })
                ->get();
        } else {
            // Send to all students with phone numbers
            $students = User::where('role', 3)
                ->where(function($query) {
                    $query->whereNotNull('phone_number')
                          ->orWhereNotNull('mobile_number');
                })
                ->get();
        }

        foreach ($students as $student) {
            // Try phone_number first, then mobile_number
            $phoneNumber = $student->phone_number ?: $student->mobile_number;
            
            if (!empty($phoneNumber)) {
                // Add area code if available
                $fullPhoneNumber = $student->area_code ? $student->area_code . $phoneNumber : $phoneNumber;
                $smsService->sendSms($fullPhoneNumber, $smsBody);
            }
        }
    }
} 