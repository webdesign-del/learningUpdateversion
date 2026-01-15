@extends('layouts.organization')

@section('breadcrumb')
<div class="page-banner-content text-center">
    <h3 class="page-banner-heading text-white pb-15"> {{__('Microsoft Teams Settings')}} </h3>
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb justify-content-center">
            <li class="breadcrumb-item font-14"><a href="{{route('organization.dashboard')}}">{{__('Dashboard')}}</a></li>
            <li class="breadcrumb-item font-14 active" aria-current="page">{{__('Microsoft Teams Settings')}}</li>
        </ol>
    </nav>
</div>
@endsection

@section('content')
<div class="instructor-profile-right-part">
    <form method="POST" action="{{route('organization.teams_setting.update')}}">
        @csrf
        <div class="instructor-profile-info-box">
            <div class="instructor-my-courses-title d-flex justify-content-between align-items-center">
                <h6>{{ __('Microsoft Teams Settings') }}</h6>
            </div>
            <div class="row">
                <div class="col-md-12 mb-30">
                    <label class="font-medium font-15 color-heading">{{__('Client ID')}}</label>
                    <input type="text" name="client_id" value="{{@$teams->client_id}}" class="form-control" placeholder="{{__('Client ID')}}">
                    @if ($errors->has('client_id'))
                    <span class="text-danger"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('client_id') }}</span>
                    @endif
                </div>
                <div class="col-md-12 mb-30">
                    <label class="font-medium font-15 color-heading">{{__('Client Secret')}}</label>
                    <input type="text" name="client_secret" value="{{@$teams->client_secret}}" class="form-control" placeholder="{{__('Client Secret')}}">
                    @if ($errors->has('client_secret'))
                    <span class="text-danger"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('client_secret') }}</span>
                    @endif
                </div>
                <div class="col-md-12 mb-30">
                    <label class="font-medium font-15 color-heading">{{__('Tenant ID')}}</label>
                    <input type="text" name="tenant_id" value="{{@$teams->tenant_id}}" class="form-control" placeholder="{{__('Tenant ID')}}">
                    @if ($errors->has('tenant_id'))
                    <span class="text-danger"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('tenant_id') }}</span>
                    @endif
                </div>
                <div class="col-md-12 mb-30">
                    <label class="font-medium font-15 color-heading">{{__('User ID (Email)')}}</label>
                    <input type="text" name="user_id" value="{{@$teams->user_id}}" class="form-control" placeholder="{{__('User ID (Email)')}}">
                    @if ($errors->has('user_id'))
                    <span class="text-danger"><i class="fas fa-exclamation-triangle"></i> {{ $errors->first('user_id') }}</span>
                    @endif
                </div>
                <div class="col-md-12 mb-30">
                    <label class="font-medium font-15 color-heading">{{__('Status')}}</label>
                    <select name="status" required id="status" class="form-control">
                        <option value="">{{__('Select Option')}}</option>
                        <option value="1" {{ @$teams->status == 1 ? 'selected' : '' }}>{{ __('Enable') }}</option>
                        <option value="0" {{ @$teams->status != 1 ? 'selected' : '' }}>{{ __('Disable') }}</option>
                    </select>
                </div>
            </div>
        </div>
        <div class="col-12 d-flex justify-content-end">
            <button type="submit" class="theme-btn theme-button1 theme-button3 font-15 fw-bold">{{__('Save Settings')}}</button>
        </div>
    </form>
</div>
@endsection 