<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Services\EmailSendService;
use App\Models\Category;
use App\Models\Instructor;
use App\Models\Student;
use App\Models\User;
use App\Traits\ApiStatusTrait;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Laravel\Socialite\Facades\Socialite;

class AuthController extends Controller
{

    use ApiStatusTrait;

    public function register(Request $request)
    {
        $validate = $request->validate([
            'first_name' => 'required|max:255',
            'last_name' => 'required|max:255',
            'email' => 'required|email|max:64|unique:users',
            'area_code' => 'required',
            'mobile_number' => 'bail|required|numeric|unique:users',
            'password' => [
                'required',
                'min:6',
                'max:64',
                // 'regex:/^.*(?=.{3,})(?=.*[a-zA-Z])(?=.*[0-9])(?=.*[\d\x]).*$/',
                'confirmed'
            ],
            'role' => 'required|in:2,3', // 2=instructor, 3=student
        ]);

        // If role is student, category_id is required
        if ($request->role == 3) {
            $request->validate([
                'category_id' => 'required|exists:categories,id'
            ]);
        }

        try {
            DB::beginTransaction();
            $this->_registerOrLoginUser($validate, $request->category_id ?? null);
            DB::commit();
            return $this->success([], __('Successfully Registered'));
        } catch (\Exception $e) {
            DB::rollBack();
            return $this->failed([], $e->getMessage());
        }
    }


    protected function _registerOrLoginUser($data, $category_id = null)
    {
        $user = User::where('email', '=', $data['email'])->first();

        if (!$user) {
            $user = new User();
            $user->name = $data['first_name'].' '.$data['last_name'];
            $user->area_code =  str_replace("+","",$data['area_code']);
            $user->mobile_number = $data['mobile_number'];
            $user->email = $data['email'];
            $user->phone_number = $data['mobile_number'];
            $user->remember_token = request()->input('_token');
            $user->email_verified_at = get_option('registration_email_verification') == 1 ? NULL : now();
            $user->password = bcrypt($data['password']);
            $user->role = $data['role'];
            $user->save();

            // Create student or instructor based on role
            if ($data['role'] == USER_ROLE_STUDENT) {
                $student_data = [
                    'user_id' => $user->id,
                    'first_name' => $data['first_name'],
                    'last_name' => $data['last_name'],
                    'phone_number' => $user->phone_number,
                    'category_id' => $category_id,
                    'status' => get_option('private_mode') ? STATUS_PENDING : STATUS_ACCEPTED
                ];

                Student::create($student_data);
            } elseif ($data['role'] == USER_ROLE_INSTRUCTOR) {
                $instructor_data = [
                    'user_id' => $user->id,
                    'first_name' => $data['first_name'],
                    'last_name' => $data['last_name'],
                    'phone_number' => $user->phone_number,
                    'status' => get_option('private_mode') ? STATUS_PENDING : STATUS_ACCEPTED
                ];

                Instructor::create($instructor_data);
            }

            if(get_option('registration_system_bonus_mode', 0)){
                $balance = get_option('registration_bonus_amount');
                $user->increment('balance', decimal_to_int($balance));
                createTransaction($user->id, $balance, TRANSACTION_REGISTRATION_BONUS, 'Registration Bonus');
            }

            if (get_option('registration_email_verification') == 1){
                $sendEmail = new EmailSendService();
                $sendEmail->sendVerifyEmail($user, route('user.email.verification',$user->remember_token));
            }
        }
    }

    public function login(Request $request)
    {
        $request->validate([
            'email' => 'required',
            'password' => 'required',
        ]);

        $credentials = $request->only('email', 'password');
        if (Auth::attempt($credentials)) {
            $user = Auth::user();
            $token = $user->createToken('auth_token')->accessToken;
            return $this->success(['token' => $token, 'user' => $user], __('Login successful'));
        }
        return $this->failed([], __('Invalid credentials'));
    }

    public function logout(Request $request)
    {
        $request->user()->token()->revoke();
        return $this->success([], __('Logout successful'));
    }

    public function user(Request $request)
    {
        return $this->success(['user' => $request->user()]);
    }

    public function socialLogin(Request $request)
    {
        $request->validate([
            'provider' => 'required|in:google,facebook,twitter,linkedin',
            'access_token' => 'required',
        ]);

        try {
            $provider = $request->provider;
            $accessToken = $request->access_token;

            // Get user data from social provider
            $socialUser = Socialite::driver($provider)->userFromToken($accessToken);

            if (!$socialUser) {
                return $this->failed([], __('Unable to get user data from social provider'));
            }

            $user = User::where('email', $socialUser->email)->first();

            if (!$user) {
                // Create new user
                $user = new User();
                $user->name = $socialUser->name;
                $user->email = $socialUser->email;
                $user->provider_id = $socialUser->id;
                $user->avatar = $socialUser->avatar;
                $user->role = USER_ROLE_STUDENT; // Default to student
                $user->email_verified_at = now();
                $user->save();

                // Create student record
                $fullName = $socialUser->name;
                $nameParts = explode(' ', $fullName);
                $firstName = $nameParts[0] ?? '';
                $lastName = implode(' ', array_slice($nameParts, 1)) ?: '';

                $student = new Student();
                $student->user_id = $user->id;
                $student->first_name = $firstName;
                $student->last_name = $lastName;
                $student->status = get_option('private_mode') ? STATUS_PENDING : STATUS_ACCEPTED;
                $student->save();
            }

            $token = $user->createToken('auth_token')->accessToken;
            return $this->success(['token' => $token, 'user' => $user], __('Login successful'));

        } catch (Exception $e) {
            return $this->failed([], $e->getMessage());
        }
    }
}
