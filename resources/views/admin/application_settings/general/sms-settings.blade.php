@extends('layouts.admin')

@section('content')
    <div class="page-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="breadcrumb__content">
                        <div class="breadcrumb__content__left">
                            <div class="breadcrumb__title">
                                <h2>{{ __('SMS Settings') }}</h2>
                            </div>
                        </div>
                        <div class="breadcrumb__content__right">
                            <nav aria-label="breadcrumb">
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="{{route('admin.dashboard')}}">{{__('Dashboard')}}</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">{{ __('SMS Settings') }}</li>
                                </ul>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-3 col-md-4">
                    @include('admin.application_settings.sidebar')
                </div>
                <div class="col-lg-9 col-md-8">
                    <div class="email-inbox__area bg-style form-horizontal__item bg-style admin-general-settings-page">
                        <div class="item-top mb-30"><h2>{{ __('Exotel SMS Settings') }}</h2></div>
                        <form action="{{route('settings.sms-settings.update')}}" method="post" class="form-horizontal">
                            @csrf
                            <div class="row input__group mb-25">
                                <label class="col-lg-3">{{__('Exotel SID')}} <span class="text-danger">*</span></label>
                                <div class="col-lg-9">
                                    <input type="text" name="EXOTEL_SID" value="{{get_option('EXOTEL_SID')}}" class="form-control" required>
                                </div>
                            </div>
                            <div class="row input__group mb-25">
                                <label class="col-lg-3">{{__('Exotel Token')}} <span class="text-danger">*</span></label>
                                <div class="col-lg-9">
                                    <input type="text" name="EXOTEL_TOKEN" value="{{get_option('EXOTEL_TOKEN')}}" class="form-control" required>
                                </div>
                            </div>
                            <div class="row input__group mb-25">
                                <label class="col-lg-3">{{__('Exotel From Number')}} <span class="text-danger">*</span></label>
                                <div class="col-lg-9">
                                    <input type="text" name="EXOTEL_FROM" value="{{get_option('EXOTEL_FROM')}}" class="form-control" required>
                                </div>
                            </div>
                            <div class="row input__group mb-25">
                                <div class="col-lg-9 offset-lg-3">
                                    <button type="submit" class="btn btn-primary">{{__('Save Settings')}}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection 