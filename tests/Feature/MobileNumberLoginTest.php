<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Student;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class MobileNumberLoginTest extends TestCase
{
    use RefreshDatabase;

    public function test_user_can_login_with_mobile_number()
    {
        // Create a user with mobile number
        $user = User::factory()->create([
            'mobile_number' => '1234567890',
            'role' => 3, // Student role
        ]);

        // Create associated student record
        Student::create([
            'user_id' => $user->id,
            'first_name' => 'Test',
            'last_name' => 'User',
            'status' => 1, // Approved status
        ]);

        // Attempt to login with mobile number
        $response = $this->post('/login', [
            'email' => '1234567890',
            'password' => 'password',
        ]);

        $response->assertRedirect('/');
        $this->assertAuthenticated();
    }

    public function test_user_can_login_with_formatted_mobile_number()
    {
        // Create a user with mobile number
        $user = User::factory()->create([
            'mobile_number' => '1234567890',
            'role' => 3, // Student role
        ]);

        // Create associated student record
        Student::create([
            'user_id' => $user->id,
            'first_name' => 'Test',
            'last_name' => 'User',
            'status' => 1, // Approved status
        ]);

        // Attempt to login with formatted mobile number
        $response = $this->post('/login', [
            'email' => '123-456-7890',
            'password' => 'password',
        ]);

        $response->assertRedirect('/');
        $this->assertAuthenticated();
    }

    public function test_invalid_mobile_number_returns_error()
    {
        // Attempt to login with invalid mobile number
        $response = $this->post('/login', [
            'email' => '123',
            'password' => 'password',
        ]);

        $response->assertRedirect('/login');
        $response->assertSessionHasErrors();
    }

    public function test_user_can_still_login_with_email()
    {
        // Create a user with email
        $user = User::factory()->create([
            'email' => 'test@example.com',
            'role' => 3, // Student role
        ]);

        // Create associated student record
        Student::create([
            'user_id' => $user->id,
            'first_name' => 'Test',
            'last_name' => 'User',
            'status' => 1, // Approved status
        ]);

        // Attempt to login with email
        $response = $this->post('/login', [
            'email' => 'test@example.com',
            'password' => 'password',
        ]);

        $response->assertRedirect('/');
        $this->assertAuthenticated();
    }
} 