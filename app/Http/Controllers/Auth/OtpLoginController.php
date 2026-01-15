<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Http\Services\OtpService;
use App\Traits\General;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Session;

class OtpLoginController extends Controller
{
    use General;

    protected $otpService;

    public function __construct(OtpService $otpService)
    {
        $this->otpService = $otpService;
    }

    /**
     * Show OTP login form
     */
    public function showOtpLoginForm()
    {
        $data['pageTitle'] = __('Login with OTP');
        $data['title'] = __('Login with OTP');
        return view('auth.otp-login', $data);
    }

    /**
     * Send OTP to mobile number
     */
    public function sendOtp(Request $request)
    {
        $request->validate([
            'mobile_number' => 'required|numeric',
            'area_code' => 'nullable|string|max:10'
        ]);

        $result = $this->otpService->generateAndSendOtp(
            $request->mobile_number,
            $request->area_code
        );

        if ($result['success']) {
            // Store user_id in session for OTP verification
            Session::put('otp_user_id', $result['user_id']);
            Session::put('otp_mobile_number', $request->mobile_number);
            
            $this->showToastrMessage('success', $result['message']);
            return redirect()->route('otp.verify');
        } else {
            $this->showToastrMessage('error', $result['message']);
            return redirect()->back()->withInput();
        }
    }

    /**
     * Show OTP verification form
     */
    public function showOtpVerificationForm()
    {
        if (!Session::has('otp_user_id')) {
            return redirect()->route('otp.login');
        }

        $data['pageTitle'] = __('Verify OTP');
        $data['title'] = __('Verify OTP');
        $data['mobile_number'] = Session::get('otp_mobile_number');
        return view('auth.otp-verify', $data);
    }

    /**
     * Verify OTP and login user
     */
    public function verifyOtp(Request $request)
    {
        $request->validate([
            'otp' => 'required|string|size:6'
        ]);

        $userId = Session::get('otp_user_id');
        
        if (!$userId) {
            return redirect()->route('otp.login');
        }

        $result = $this->otpService->verifyOtp($userId, $request->otp);

        if ($result['success']) {
            // Login the user
            Auth::login($result['user']);
            
            // Clear session data
            Session::forget(['otp_user_id', 'otp_mobile_number']);
            
            $this->showToastrMessage('success', __('Successfully logged in!'));
            
            // Redirect based on user role
            if (Auth::user()->is_admin()) {
                return redirect(route('admin.dashboard'));
            } else {
                return redirect(route('main.index'));
            }
        } else {
            $this->showToastrMessage('error', $result['message']);
            return redirect()->back();
        }
    }

    /**
     * Resend OTP
     */
    public function resendOtp()
    {
        $userId = Session::get('otp_user_id');
        
        if (!$userId) {
            return redirect()->route('otp.login');
        }

        $result = $this->otpService->resendOtp($userId);

        if ($result['success']) {
            $this->showToastrMessage('success', $result['message']);
        } else {
            $this->showToastrMessage('error', $result['message']);
        }

        return redirect()->back();
    }

    /**
     * Cancel OTP login and go back to regular login
     */
    public function cancelOtpLogin()
    {
        Session::forget(['otp_user_id', 'otp_mobile_number']);
        return redirect()->route('login');
    }
} 