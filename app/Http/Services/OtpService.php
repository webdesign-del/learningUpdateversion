<?php

namespace App\Http\Services;

use App\Models\User;
use App\Models\UserOtp;
use App\Http\Services\ExotelSmsService;
use Carbon\Carbon;
use Illuminate\Support\Facades\Log;

class OtpService
{
    protected $smsService;

    public function __construct(ExotelSmsService $smsService)
    {
        $this->smsService = $smsService;
    }

    /**
     * Generate and send OTP for mobile number login
     *
     * @param string $mobileNumber
     * @param string $areaCode
     * @return array
     */
    public function generateAndSendOtp($mobileNumber, $areaCode = null)
    {
        try {
            // Find user by mobile number
            $user = User::where('mobile_number', $mobileNumber)->first();
            
            if (!$user) {
                return [
                    'success' => false,
                    'message' => __('No account found with this mobile number.')
                ];
            }

            // Check if user is blocked or pending
            if ($user->role == USER_ROLE_STUDENT) {
                if ($user->student && $user->student->status == STATUS_REJECTED) {
                    return [
                        'success' => false,
                        'message' => __('Your account has been blocked!')
                    ];
                }
                
                if ($user->student && $user->student->status == STATUS_PENDING) {
                    return [
                        'success' => false,
                        'message' => __('Your account is pending approval.')
                    ];
                }
            }

            // Generate OTP
            $otp = $this->generateOtp();
            
            // Set expiration time (10 minutes from now)
            $expiresAt = Carbon::now()->addMinutes(10);

            // Delete any existing unverified OTPs for this user
            UserOtp::where('user_id', $user->id)
                  ->whereNull('verified_at')
                  ->delete();

            // Create new OTP record
            $userOtp = UserOtp::create([
                'user_id' => $user->id,
                'otp' => $otp,
                'expires_at' => $expiresAt,
                'attempts' => 0
            ]);

            // Send SMS
            $fullMobileNumber = ($areaCode ? $areaCode : $user->area_code) . $mobileNumber;
            $message = __('Your OTP for login is: ') . $otp . '. ' . __('Valid for 10 minutes.');
            
            $smsSent = $this->smsService->sendSms($fullMobileNumber, $message);

            if (!$smsSent) {
                Log::error('Failed to send OTP SMS to: ' . $fullMobileNumber);
                return [
                    'success' => false,
                    'message' => __('Failed to send OTP. Please try again.')
                ];
            }

            return [
                'success' => true,
                'message' => __('OTP sent successfully to your mobile number.'),
                'user_id' => $user->id
            ];

        } catch (\Exception $e) {
            Log::error('OTP generation error: ' . $e->getMessage());
            return [
                'success' => false,
                'message' => __('Something went wrong. Please try again.')
            ];
        }
    }

    /**
     * Verify OTP and login user
     *
     * @param int $userId
     * @param string $otp
     * @return array
     */
    public function verifyOtp($userId, $otp)
    {
        try {
            $userOtp = UserOtp::where('user_id', $userId)
                             ->where('otp', $otp)
                             ->whereNull('verified_at')
                             ->where('expires_at', '>', now())
                             ->first();

            if (!$userOtp) {
                return [
                    'success' => false,
                    'message' => __('Invalid or expired OTP.')
                ];
            }

            // Check attempts limit (max 3 attempts)
            if ($userOtp->attempts >= 3) {
                return [
                    'success' => false,
                    'message' => __('Too many failed attempts. Please request a new OTP.')
                ];
            }

            // Mark OTP as verified
            $userOtp->markAsVerified();

            // Get user
            $user = User::find($userId);
            
            if (!$user) {
                return [
                    'success' => false,
                    'message' => __('User not found.')
                ];
            }

            // Check if user is blocked or pending
            if ($user->role == USER_ROLE_STUDENT) {
                if ($user->student && $user->student->status == STATUS_REJECTED) {
                    return [
                        'success' => false,
                        'message' => __('Your account has been blocked!')
                    ];
                }
                
                if ($user->student && $user->student->status == STATUS_PENDING) {
                    return [
                        'success' => false,
                        'message' => __('Your account is pending approval.')
                    ];
                }
            }

            // Check email verification if required
            if (get_option('registration_email_verification') == 1) {
                if (!$user->hasVerifiedEmail()) {
                    return [
                        'success' => false,
                        'message' => __('Your email is not verified!')
                    ];
                }
            }

            return [
                'success' => true,
                'message' => __('OTP verified successfully.'),
                'user' => $user
            ];

        } catch (\Exception $e) {
            Log::error('OTP verification error: ' . $e->getMessage());
            return [
                'success' => false,
                'message' => __('Something went wrong. Please try again.')
            ];
        }
    }

    /**
     * Generate a 6-digit OTP
     *
     * @return string
     */
    protected function generateOtp()
    {
        return str_pad(rand(0, 999999), 6, '0', STR_PAD_LEFT);
    }

    /**
     * Resend OTP
     *
     * @param int $userId
     * @return array
     */
    public function resendOtp($userId)
    {
        try {
            $user = User::find($userId);
            
            if (!$user) {
                return [
                    'success' => false,
                    'message' => __('User not found.')
                ];
            }

            // Delete any existing unverified OTPs
            UserOtp::where('user_id', $userId)
                  ->whereNull('verified_at')
                  ->delete();

            // Generate new OTP
            $otp = $this->generateOtp();
            $expiresAt = Carbon::now()->addMinutes(10);

            // Create new OTP record
            UserOtp::create([
                'user_id' => $userId,
                'otp' => $otp,
                'expires_at' => $expiresAt,
                'attempts' => 0
            ]);

            // Send SMS
            $fullMobileNumber = $user->area_code . $user->mobile_number;
            $message = __('Your new OTP for login is: ') . $otp . '. ' . __('Valid for 10 minutes.');
            
            $smsSent = $this->smsService->sendSms($fullMobileNumber, $message);

            if (!$smsSent) {
                Log::error('Failed to send resend OTP SMS to: ' . $fullMobileNumber);
                return [
                    'success' => false,
                    'message' => __('Failed to send OTP. Please try again.')
                ];
            }

            return [
                'success' => true,
                'message' => __('New OTP sent successfully.')
            ];

        } catch (\Exception $e) {
            Log::error('OTP resend error: ' . $e->getMessage());
            return [
                'success' => false,
                'message' => __('Something went wrong. Please try again.')
            ];
        }
    }
} 