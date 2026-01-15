@extends('layouts.admin')

@section('content')
    <div class="page-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-3 col-md-4">
                    @include('admin.application_settings.sidebar')
                </div>
                <div class="col-lg-9 col-md-8">
                    <div class="email-inbox__area bg-style">
                        <div class="item-top mb-30 d-flex justify-content-between">
                            <h2>{{ __(@$title) }}</h2>
                        </div>
                        @if($EXOTEL_SID && $EXOTEL_TOKEN && $EXOTEL_FROM)
                            <!-- Show the SMS configuration fields -->
                            <form action="{{ route('settings.sms-settings.update') }}" method="POST">
                                @csrf
                                <div class="form-group mb-2">
                                    <label for="EXOTEL_SID">Exotel SID</label>
                                    <input type="text" class="form-control" name="EXOTEL_SID" id="EXOTEL_SID" value="{{ $EXOTEL_SID }}">
                                </div>
                                <div class="form-group mb-2">
                                    <label for="EXOTEL_TOKEN">Exotel Token</label>
                                    <input type="text" class="form-control" name="EXOTEL_TOKEN" id="EXOTEL_TOKEN" value="{{ $EXOTEL_TOKEN }}">
                                </div>
                                <div class="form-group mb-2">
                                    <label for="EXOTEL_FROM">Exotel From</label>
                                    <input type="text" class="form-control" name="EXOTEL_FROM" id="EXOTEL_FROM" value="{{ $EXOTEL_FROM }}">
                                </div>
                                <button type="submit" class="btn btn-primary">Save</button>
                            </form>
                        @else
                            <div class="alert alert-warning">
                                Please fill in your SMS settings to configure SMS.
                            </div>
                            <!-- Optionally, show the form to fill them for the first time -->
                            <form action="{{ route('settings.sms-settings.update') }}" method="POST">
                                @csrf
                                <div class="form-group mb-3">
                                    <label for="EXOTEL_SID">Exotel SID</label>
                                    <input type="text" class="form-control" name="EXOTEL_SID">
                                </div>
                                <div class="form-group mb-3">
                                    <label for="EXOTEL_TOKEN">Exotel Token</label>
                                    <input type="text" class="form-control" name="EXOTEL_TOKEN" >
                                </div>
                                <div class="form-group mb-3">
                                    <label for="EXOTEL_FROM">Exotel From</label>
                                    <input type="text" class="form-control" name="EXOTEL_FROM" >
                                </div>
                                <button type="submit" class="btn btn-primary">Save</button>
                            </form>
                        @endif
                        <hr>
                        <div class="item-top mb-30 d-flex justify-content-between">
                            <h4>{{ __('Send Test SMS') }}</h4>
                        </div>
                        <form action="{{ route('settings.send-test-sms') }}" method="post" class="form-inline">
                            @csrf
                            <div class="form-group mb-2">
                                <label for="to" class="mr-2">{{__('Mobile Number')}}</label>
                                <input type="text" name="to" id="to" class="form-control" placeholder="e.g. 91XXXXXXXXXX" required>
                            </div>
                            <button type="submit" class="btn btn-success mb-2 ml-2">{{__('Send Test SMS')}}</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection 