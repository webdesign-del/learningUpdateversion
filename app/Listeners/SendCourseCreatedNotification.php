<?php

namespace App\Listeners;

use App\Events\CourseCreated;
use App\Http\Services\EmailSendService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Support\Facades\Log;

class SendCourseCreatedNotification // implements ShouldQueue
{
    use InteractsWithQueue;

    /**
     * Create the event listener.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Handle the event.
     *
     * @param  \App\Events\CourseCreated  $event
     * @return void
     */
    public function handle(CourseCreated $event)
    {
        // Debug logging - this will appear in storage/logs/laravel.log
        Log::info('SendCourseCreatedNotification started', [
            'course_id' => $event->course->id ?? 'no course id',
            'course_title' => $event->course->title ?? 'no title',
            'timestamp' => now()
        ]);
        
        $emailService = new EmailSendService();
        
        // Send email to students
        $emailService->sendNewCourseCreatedToStudents($event->course);
        
        // Send SMS to students
        $emailService->sendNewCourseCreatedSmsToStudents($event->course);
        
        Log::info('SendCourseCreatedNotification completed');
    }
    
} 