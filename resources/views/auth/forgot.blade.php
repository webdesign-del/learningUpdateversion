@extends('layouts.auth')

@section('content')
    <!-- Forgot Password Area Start -->
    <section class="sign-up-page p-0" style="min-height:100vh;display:flex;align-items:center;background:#f8f9fa;">
        <div class="container-fluid p-0">
            <div class="row justify-content-center align-items-center" style="min-height:100vh;">
                <div class="col-md-5 d-none d-md-block" style="border-radius:1rem 0 0 1rem;">
                    <div class="sign-up-left-content p-5 d-flex flex-column justify-content-center align-items-center h-100">
                        <div class="sign-up-top-logo mb-2">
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
                        <form action="{{ route('forget-password.email') }}" method="post">
                            @csrf
                            <h5 class="mb-2 font-weight-bold text-center" style="font-size:2rem;">{{ __(get_option('forgot_title')) }}</h5>
                            <p class="font-14 mb-4 text-muted text-center">{{ __('Remember your password?') }} <a href="{{ route('login') }}" class="color-hover text-decoration-underline font-medium">{{ __('Sign In') }}</a></p>
                            
                            <div class="forgot-pass-text mb-4 mt-3 text-center">
                                <p class="mb-2 text-muted">{{ __(get_option('forgot_subtitle')) }}</p>
                            </div>
                            
                            <div class="form-group mb-4">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="forgot-email">{{ __('Email') }} <span class="text-danger">*</span></label>
                                <input type="email" id="forgot-email" name="email" value="{{old('email')}}" class="form-control form-control-lg" placeholder="{{ __('Type your email') }}" style="border-radius:0.5rem;">
                                @if ($errors->has('email'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('email') }}</span>
                                @endif
                            </div>
                            
                            <button type="submit" class="theme-btn theme-button1 theme-button3 font-15 fw-bold w-100 mb-3" style="padding:0.75rem 0;font-size:1.1rem;border-radius:0.5rem;transition:background 0.2s;background-color: #d45276; color: #fff;">{{ __(get_option('forgot_btn_name')) }}</button>
                            
                            <div class="text-center mt-3">
                                <a href="{{ route('login') }}" class="color-hover text-decoration-underline font-medium">{{ __('Back to Login?') }}</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Forgot Password Area End -->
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
    .sign-up-left-content,
    .sign-up-bottom-img {
        display: none !important;
    }
}
</style>
@endpush
