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
                    <div class="sign-up-right-content w-100 px-4 py-5" style="max-width:420px;margin:auto;">
                        <form method="POST" action="{{route('store.sign-up')}}">
                            @csrf
                            <h5 class="mb-2 font-weight-bold text-center" style="font-size:2rem;">{{__('Create an Account')}}</h5>
                            <p class="font-14 mb-4 text-muted text-center">{{__('Already have an account?')}} <a href="{{route('login')}}" class="color-hover text-decoration-underline font-medium">{{__('Sign In')}}</a></p>

                            <div class="form-group mb-4">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="email">{{__('Email')}} <span class="text-danger">*</span></label>
                                <input type="email" name="email" id="email" value="{{old('email')}}" class="form-control form-control-lg" placeholder="Type your email" style="border-radius:0.5rem;">
                                @if ($errors->has('email'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('email') }}</span>
                                @endif
                            </div>
                            <div class="row g-2 mb-4">
                                <div class="col-4">
                                    <label class="label-text-title color-heading font-medium font-16 mb-2">{{ __('Code') }}</label>
                                    <select class="form-select form-control-lg" name="area_code" style="border-radius:0.5rem;">
                                        @foreach ($countries as $country)
                                        <option value="{{ $country->phonecode }}" @if(old('area_code')==$country->phonecode) selected @endif>{{ $country->short_name.'('.$country->phonecode.')' }}</option>
                                        @endforeach
                                    </select>
                                    @if ($errors->has('area_code'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('area_code') }}</span>
                                    @endif
                                </div>
                                <div class="col-8">
                                    <label class="label-text-title color-heading font-medium font-16 mb-2" for="mobile_number">{{__('Phone Number')}}</label>
                                    <input type="text" name="mobile_number" id="mobile_number" value="{{old('mobile_number')}}" class="form-control form-control-lg" placeholder="Type your mobile number" style="border-radius:0.5rem;">
                                    @if ($errors->has('mobile_number'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('mobile_number') }}</span>
                                    @endif
                                </div>
                            </div>
                            <div class="row g-2 mb-4">
                                <div class="col-6">
                                    <label class="label-text-title color-heading font-medium font-16 mb-2" for="first_name">{{__('First Name')}} <span class="text-danger">*</span></label>
                                    <input type="text" name="first_name" id="first_name" value="{{old('first_name')}}" class="form-control form-control-lg" placeholder="{{__('First Name')}}" style="border-radius:0.5rem;">
                                    @if ($errors->has('first_name'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('first_name') }}</span>
                                    @endif
                                </div>
                                <div class="col-6">
                                    <label class="label-text-title color-heading font-medium font-16 mb-2" for="last_name">{{__('Last Name')}} <span class="text-danger">*</span></label>
                                    <input type="text" name="last_name" id="last_name" value="{{old('last_name')}}" class="form-control form-control-lg" placeholder="{{__('Last Name')}}" style="border-radius:0.5rem;">
                                    @if ($errors->has('last_name'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('last_name') }}</span>
                                    @endif
                                </div>
                            </div>
                            
                            <!-- Role Selection -->
                            <div class="form-group mb-4">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="role">{{__('Select Your Role')}} <span class="text-danger">*</span></label>
                                <select class="form-select form-control-lg" name="role" id="role" style="border-radius:0.5rem;" onchange="toggleCategoryField()">
                                    <option value="">{{ __('Select Role') }}</option>
                                    <option value="2" @if(old('role') == 2) selected @endif>{{ __('Instructor') }}</option>
                                    <option value="3" @if(old('role') == 3) selected @endif>{{ __('Student') }}</option>
                                </select>
                                @if ($errors->has('role'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('role') }}</span>
                                @endif
                            </div>

                            <!-- Category Selection (for Students) -->
                            <div class="form-group mb-4" id="categoryField" style="display: none;">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="category_id">{{__('Select Course Category')}} <span class="text-danger">*</span></label>
                                <select class="form-select form-control-lg" name="category_id" id="category_id" style="border-radius:0.5rem;">
                                    <option value="">{{ __('Select Category') }}</option>
                                    @foreach ($categories as $category)
                                        <option value="{{ $category->id }}" @if(old('category_id') == $category->id) selected @endif>{{ $category->name }}</option>
                                    @endforeach
                                </select>
                                @if ($errors->has('category_id'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('category_id') }}</span>
                                @endif
                            </div>

                            <div class="form-group mb-4">
                                <label class="label-text-title color-heading font-medium font-16 mb-2" for="password">{{__('Password')}} <span class="text-danger">*</span></label>
                                <div class="input-group position-relative">
                                    <input class="form-control password form-control-lg" id="password" name="password" value="{{old('password')}}" placeholder="*********" type="password" style="border-radius:0.5rem;">
                                    <span class="input-group-text bg-white border-0 position-absolute end-0 top-0 h-100 d-flex align-items-center" style="cursor:pointer;z-index:2;"><span class="toggle cursor fas fa-eye pass-icon"></span></span>
                                </div>
                                @if ($errors->has('password'))
                                    <span class="text-danger small"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('password') }}</span>
                                @endif
                            </div>
                            <div class="mb-4">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="flexCheckChecked" checked>
                                    <label class="form-check-label small text-muted" for="flexCheckChecked">
                                        By clicking Create account, I agree that I have read and accepted the <a href="{{ route('terms-conditions') }}" class="text-primary text-decoration-underline">Terms of Use</a> and <a href="{{ route('privacy-policy') }}" class="text-primary text-decoration-underline">Privacy Policy.</a>
                                    </label>
                                </div>
                            </div>
                            <button type="submit" class="theme-btn theme-button1 theme-button3 font-15 fw-bold w-100 mb-3" style="padding:0.75rem 0;font-size:1.1rem;border-radius:0.5rem;transition:background 0.2s;background-color: #d45276; color: #fff;">{{__('Sign Up')}}</button>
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
function toggleCategoryField() {
    const roleSelect = document.getElementById('role');
    const categoryField = document.getElementById('categoryField');
    const categorySelect = document.getElementById('category_id');
    
    if (roleSelect.value === '3') { // Student role
        categoryField.style.display = 'block';
        categorySelect.setAttribute('required', 'required');
    } else {
        categoryField.style.display = 'none';
        categorySelect.removeAttribute('required');
        categorySelect.value = '';
    }
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    toggleCategoryField();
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
    .sign-up-left-content,
    .sign-up-bottom-img {
        display: none !important;
    }
}
</style>
@endpush
