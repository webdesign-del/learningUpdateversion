<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        // Insert the new email template
        DB::table('notification_email_templates')->insert([
            'category' => 'Course',
            'slug' => 'new-course-created-student',
            'subject' => 'New Course Available: {{COURSE_TITLE}}',
            'body' => '<div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px;">
    <div style="background-color: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <h2 style="color: #333; margin-bottom: 10px;">🎉 New Course Available!</h2>
        <p style="color: #666; margin-bottom: 15px;">Hello there!</p>
        <p style="color: #666; margin-bottom: 15px;">We\'re excited to let you know that a new course has been created and is now available for enrollment.</p>
    </div>
    
    <div style="background-color: #ffffff; border: 1px solid #e9ecef; border-radius: 8px; padding: 20px; margin-bottom: 20px;">
        <h3 style="color: #333; margin-bottom: 10px;">{{COURSE_TITLE}}</h3>
        <p style="color: #666; margin-bottom: 15px; line-height: 1.6;">{{COURSE_DESCRIPTION}}</p>
        <p style="color: #666; margin-bottom: 15px;"><strong>Instructor:</strong> {{INSTRUCTOR_NAME}}</p>
    </div>
    
    <div style="text-align: center; margin-bottom: 20px;">
        <a href="{{COURSE_LINK}}" style="background-color: #007bff; color: #ffffff; padding: 12px 30px; text-decoration: none; border-radius: 5px; display: inline-block; font-weight: bold;">View Course Details</a>
    </div>
    
    <div style="background-color: #f8f9fa; padding: 15px; border-radius: 8px; text-align: center;">
        <p style="color: #666; margin: 0; font-size: 14px;">Stay updated with the latest courses and learning opportunities!</p>
        <p style="color: #666; margin: 5px 0 0 0; font-size: 12px;">Best regards,<br>{{app_name}} Team</p>
    </div>
</div>',
            'variables' => '{{COURSE_TITLE}}, {{COURSE_DESCRIPTION}}, {{INSTRUCTOR_NAME}}, {{COURSE_LINK}}, {{app_name}}',
            'status' => 1,
            'created_at' => now(),
            'updated_at' => now(),
        ]);
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        DB::table('notification_email_templates')->where('slug', 'new-course-created-student')->delete();
    }
}; 