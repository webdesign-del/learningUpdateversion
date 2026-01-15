@extends('layouts.auth')

@section('content')
    <!-- Sing Up Area Start -->
    <section class="sign-up-page p-0" style="min-height:100vh;display:flex;align-items:center;background:#f8f9fa;">
        <div class="container-fluid p-0">
            <div class="row justify-content-center align-items-center" style="min-height:100vh;">
                <div class="col-md-5 d-none d-md-block" style="border-radius:1rem 0 0 1rem; rgba(0,0,0,0.05);">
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
                    <div class="sign-up-right-content  w-100 px-4 py-5 " style="max-width:420px;margin:auto;">
                        <form method="POST" action="{{ route('login') }}">
                            @csrf

                            <h5 class="mb-2 font-weight-bold text-center" style="font-size:2rem;">{{__('Sign In')}}</h5>
                            <p class="font-14 mb-4 text-muted text-center">{{__('New User')}} ? <a href="{{route('sign-up')}}" class="color-hover text-decoration-underline font-medium">{{__('Create an Account')}}</a></p>

                            <div class="form-group mb-4">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="login-email">{{__('Email or Phone')}}</label>
                                <input type="text" id="login-email" name="email" value="{{old('email')}}" class="form-control email form-control-lg" placeholder="{{ __('Type your email or phone number') }}" style="border-radius:0.5rem;">
                                @if ($errors->has('email'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('email') }}</span>
                                @endif
                            </div>
                            <div class="form-group mb-4">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="login-password">{{__('Password')}}</label>
                                <div class="input-group position-relative">
                                    <input class="form-control password form-control-lg" id="login-password" name="password" value="{{old('password')}}" placeholder="*********" type="password" style="border-radius:0.5rem;">
                                    <span class="input-group-text bg-white border-0 position-absolute end-0 top-0 h-100 d-flex align-items-center" style="cursor:pointer;z-index:2;"><span class="toggle cursor fas fa-eye pass-icon"></span></span>
                                </div>
                                @if ($errors->has('password'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('password') }}</span>
                                @endif
                            </div>

                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <a href="{{ route('forget-password') }}" class="color-hover text-decoration-underline font-medium">{{__('Forgot Password')}}?</a>
                                <a href="{{ route('otp.login') }}" class="color-hover text-decoration-underline font-medium">{{__('Login with OTP')}}</a>
                            </div>
                            <button type="submit" class="theme-btn theme-button1 theme-button3 font-15 fw-bold w-100 mb-3" style="padding:0.75rem 0;font-size:1.1rem;border-radius:0.5rem;transition:background 0.2s;">{{__('Sign In')}}</button>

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
                                @if(env('LOGIN_HELP') == 'active')
                                    <div class="table-responsive login-info-table mt-4">
                                        <table class="table table-bordered bg-light rounded" style="font-size:0.95rem;">
                                            <tbody>
                                            <tr>
                                                <td id="adminCredentialShow" class="login-info cursor-pointer"><b>Admin:</b> admin@gmail.com | 123456</td>
                                                <td id="instructorCredentialShow" class="login-info cursor-pointer"><b>Instructor:</b> instructor@gmail.com | 123456</td>
                                            </tr>
                                            <tr>
                                                <td id="studentCredentialShow" class="login-info cursor-pointer"><b>Student:</b> student@gmail.com | 123456</td>
                                                <td id="affiliatorCredentialShow" class="login-info cursor-pointer"><b>Affiliator:</b> affiliator@gmail.com | 123456</td>
                                            </tr>
                                            <tr>
                                                <td colspan="2" id="organizationCredentialShow" class="login-info cursor-pointer"><b>Organization:</b> organization@gmail.com | 123456</td>
                                            </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                @endif
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Sing Up Area End -->
@endsection

@push('script')
    <script>
        "use strict"
        $('#adminCredentialShow').on('click', function (){
            $('.email').val('admin@gmail.com');
            $('.password').val('123456');
        });

        $('#instructorCredentialShow').on('click', function (){
            $('.email').val('instructor@gmail.com');
            $('.password').val('123456');
        });

        $('#studentCredentialShow').on('click', function (){
            $('.email').val('student@gmail.com');
            $('.password').val('123456');
        });

        $('#affiliatorCredentialShow').on('click', function (){
            $('.email').val('affililator@gmail.com');
            $('.password').val('123456');
        });

        $('#organizationCredentialShow').on('click', function (){
            $('.email').val('organization@gmail.com');
            $('.password').val('123456');
        });
    </script>
@endpush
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
    .login-info-table {
        font-size: 0.9rem !important;
        display: block !important;
        overflow-x: auto !important;
        width: 100% !important;
    }
    .login-info-table td {
        white-space: normal !important;
        word-break: break-all !important;
        display: block !important;
        width: 100% !important;
        border: none !important;
        border-bottom: 1px solid #dee2e6 !important;
        margin-bottom: 0.5rem !important;
    }
    .login-info-table tr {
        display: block !important;
        margin-bottom: 1rem !important;
    }
    .login-info-table tr:last-child td {
        border-bottom: none !important;
    }
    .sign-up-left-content,
    .sign-up-bottom-img {
        display: none !important;
    }
}
</style>
@endpush

