@extends('layouts.auth')

@section('content')
    <!-- OTP Login Area Start -->
    <section class="sign-up-page p-0" style="min-height:100vh;display:flex;align-items:center;background:#f8f9fa;">
        <div class="container-fluid p-0">
            <div class="row justify-content-center align-items-center" style="min-height:100vh;">
                <div class="col-md-5 d-none d-md-block" style="border-radius:1rem 0 0 1rem;">
                    <div class="sign-up-left-content p-5 d-flex flex-column justify-content-center align-items-center h-100">
                        <div class="sign-up-top-logo mb-2" >
                            <a href="{{ route('main.index') }}"><img src="{{getImageFile(get_option('app_logo'))}}" alt="logo" style="max-width:180px;"></a>
                        </div>
                        <!-- <p class="text-center text-muted mb-2" style="font-size:1.1rem;">{{ __(get_option('sign_up_left_text')) }}</p>
                        @if(get_option('sign_up_left_image'))
                            <div class="sign-up-bottom-img mt-auto">
                                <img src="{{getImageFile(get_option('sign_up_left_image'))}}" alt="hero" class="img-fluid rounded shadow" style="max-width:320px;">
                            </div>
                        @endif -->
                    </div>
                </div>
                <div class="col-md-7 col-12 d-flex align-items-center justify-content-center" style="background:#fff;border-radius:0 1rem 1rem 0;box-shadow:0 0 40px rgba(0,0,0,0.05);min-height:600px;">
                    <div class="sign-up-right-content w-100 px-4 py-5" style="max-width:420px;margin:auto;">
                        <form method="POST" action="{{ route('otp.send') }}">
                            @csrf
                            <h5 class="mb-2 font-weight-bold text-center" style="font-size:2rem;">{{__('Login with OTP')}}</h5>
                            <p class="font-14 mb-4 text-muted text-center">{{__('Enter your mobile number to receive OTP')}}</p>
                            <div class="row g-2 mb-4">
                                <div class="col-4">
                                    <label class="label-text-title color-heading font-medium font-16 mb-2">{{__('Country Code')}}</label>
                                    <select name="area_code" class="form-select form-control-lg" style="border-radius:0.5rem;">
                                        <option value="+91" {{ old('area_code') == '+91' ? 'selected' : '' }}>+91 (India)</option>
                                        <option value="+1" {{ old('area_code') == '+1' ? 'selected' : '' }}>+1 (USA/Canada)</option>
                                        <option value="+44" {{ old('area_code') == '+44' ? 'selected' : '' }}>+44 (UK)</option>
                                        <option value="+61" {{ old('area_code') == '+61' ? 'selected' : '' }}>+61 (Australia)</option>
                                        <option value="+86" {{ old('area_code') == '+86' ? 'selected' : '' }}>+86 (China)</option>
                                        <option value="+81" {{ old('area_code') == '+81' ? 'selected' : '' }}>+81 (Japan)</option>
                                        <option value="+49" {{ old('area_code') == '+49' ? 'selected' : '' }}>+49 (Germany)</option>
                                        <option value="+33" {{ old('area_code') == '+33' ? 'selected' : '' }}>+33 (France)</option>
                                        <option value="+39" {{ old('area_code') == '+39' ? 'selected' : '' }}>+39 (Italy)</option>
                                        <option value="+34" {{ old('area_code') == '+34' ? 'selected' : '' }}>+34 (Spain)</option>
                                    </select>
                                    @if ($errors->has('area_code'))
                                        <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('area_code') }}</span>
                                    @endif
                                </div>
                                <div class="col-8">
                                    <label class="label-text-title color-heading font-medium font-16 mb-2">{{__('Mobile Number')}}</label>
                                    <input type="text" name="mobile_number" value="{{old('mobile_number')}}" class="form-control form-control-lg" placeholder="{{ __('Enter your mobile number') }}" style="border-radius:0.5rem;" required>
                                    @if ($errors->has('mobile_number'))
                                        <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('mobile_number') }}</span>
                                    @endif
                                </div>
                            </div>
                            <button type="submit" class="theme-btn theme-button1 theme-button3 font-15 fw-bold w-100 mb-3" style="padding:0.75rem 0;font-size:1.1rem;border-radius:0.5rem;transition:background 0.2s;background-color: #d45276; color: #fff;">{{__('Send OTP')}}</button>
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <a href="{{ route('login') }}" class="color-hover text-decoration-underline font-medium">{{__('Login with Password')}}</a>
                                <a href="{{route('sign-up')}}" class="color-hover text-decoration-underline font-medium">{{__('Create an Account')}}</a>
                            </div>
                            <div class="social-media-login-wrap mt-4">
                                @if(env('GOOGLE_LOGIN_STATUS') == 1)
                                    <div class="mb-2">
                                        <a href="{{ route('login.google') }}" class="btn btn-outline-danger w-100 d-flex align-items-center justify-content-center gap-2" style="border-radius:0.5rem;font-weight:500;font-size:1rem;">
                                            <span class="me-2" style="display:inline-block;vertical-align:middle;"><i class="fab fa-google"></i></span>
                                            {{ __('Sign in with Google') }}
                                        </a>
                                    </div>
                                @endif
                                @if(env('FACEBOOK_LOGIN_STATUS') == 1)
                                    <div class="mb-2">
                                        <a href="{{ route('login.facebook') }}" class="btn btn-outline-primary w-100 d-flex align-items-center justify-content-center gap-2" style="border-radius:0.5rem;font-weight:500;font-size:1rem;">
                                            <span class="me-2"><i class="fab fa-facebook-f"></i></span>
                                            {{ __('Sign in with Facebook') }}
                                        </a>
                                    </div>
                                @endif
                                @if(env('TWITTER_LOGIN_STATUS') == 1)
                                    <div class="mb-2">
                                        <a href="{{ route('login.twitter') }}" class="btn btn-outline-info w-100 d-flex align-items-center justify-content-center gap-2" style="border-radius:0.5rem;font-weight:500;font-size:1rem;">
                                            <span class="me-2"><i class="fab fa-twitter"></i></span>
                                            {{ __('Sign in with Twitter') }}
                                        </a>
                                    </div>
                                @endif
                                @if(env('LINKEDIN_LOGIN_STATUS') == 1)
                                    <div class="mb-2">
                                        <a href="{{ route('login.linkedin') }}" class="btn btn-outline-secondary w-100 d-flex align-items-center justify-content-center gap-2" style="border-radius:0.5rem;font-weight:500;font-size:1rem;">
                                            <span class="me-2"><i class="fab fa-linkedin-in"></i></span>
                                            {{ __('Sign in with LinkedIn') }}
                                        </a>
                                    </div>
                                @endif
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- OTP Login Area End -->
@endsection

@push('style')
<style>
@media (max-width: 767.98px) {
    .sign-up-page {
        min-height: unset !important;
        padding: 0 !important;
        background: #f8f9fa !important;
    }
    .sign-up-right-content {
        padding: 2rem 0.5rem !important;
        max-width: 100% !important;
        min-width: 0 !important;
    }
    .form-group label,
    .form-group input,
    .form-group .input-group-text {
        font-size: 1rem !important;
    }
    .form-control,
    .form-control-lg,
    .theme-btn,
    .btn {
        width: 100% !important;
        box-sizing: border-box !important;
        font-size: 1rem !important;
        padding: 0.65rem 0.75rem !important;
        border-radius: 0.5rem !important;
    }
    .social-media-login-wrap .btn {
        display: flex !important;
        align-items: center !important;
        justify-content: center !important;
        gap: 0.5rem !important;
        font-size: 1rem !important;
        padding: 0.65rem 0.75rem !important;
    }
    .social-media-login-wrap .btn span {
        margin-right: 0 !important;
    }
    .sign-up-left-content,
    .sign-up-bottom-img {
        display: none !important;
    }
}
</style>
@endpush 