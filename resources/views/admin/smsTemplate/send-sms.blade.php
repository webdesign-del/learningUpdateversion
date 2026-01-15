@extends('layouts.admin')

@section('content')
    <div class="page-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="breadcrumb__content">
                        <div class="breadcrumb__content__left">
                            <div class="breadcrumb__title">
                                <h2>{{__('Send SMS')}}</h2>
                            </div>
                        </div>
                        <div class="breadcrumb__content__right">
                            <nav style="--bs-breadcrumb-divider: '>';"></nav>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div class="form-horizontal__item bg-style">
                        <div class="item-top mb-30">
                            <h2>{{__('Send SMS')}}</h2>
                        </div>
                        <form action="{{route('sms-template.send-sms-to-user')}}" method="post" enctype="multipart/form-data">
                            @csrf
                            <div class="form-group mb-3">
                                <label>{{__('SMS Template')}} <span class="text-danger">*</span></label>
                                <select name="sms_template_id" class="form-control" required>
                                    <option value="">-- {{__('Select Template')}} --</option>
                                    @foreach($sms_templates as $template)
                                        <option value="{{$template->id}}">{{$template->name}}</option>
                                    @endforeach
                                </select>
                                @error('sms_template_id')<span class="text-danger">{{$message}}</span>@enderror
                            </div>
                            <div class="form-group mb-3">
                                <label>{{__('Recipient Type')}} <span class="text-danger">*</span></label>
                                <select name="recipient_type" class="form-control" id="recipient_type" required onchange="toggleCsvInput()">
                                    <option value="">-- {{__('Select Recipient Type')}} --</option>
                                    <option value="all_users">{{__('All Users')}}</option>
                                    <option value="all_students">{{__('All Students')}}</option>
                                    <option value="all_instructors">{{__('All Instructors')}}</option>
                                    <option value="from_csv">{{__('From CSV File')}}</option>
                                </select>
                                @error('recipient_type')<span class="text-danger">{{$message}}</span>@enderror
                            </div>
                            <div class="form-group mb-3" id="csv_input_group" style="display:none;">
                                <label>{{__('Upload CSV (Mobile Numbers)')}}</label>
                                <input type="file" name="mobile_list" class="form-control" accept=".csv">
                                @error('mobile_list')<span class="text-danger">{{$message}}</span>@enderror
                            </div>
                            <div class="form-group">
                                <button type="submit" class="btn btn-primary">{{__('Send SMS')}}</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('script')
<script>
    function toggleCsvInput() {
        var type = document.getElementById('recipient_type').value;
        document.getElementById('csv_input_group').style.display = (type === 'from_csv') ? 'block' : 'none';
    }
</script>
@endpush 