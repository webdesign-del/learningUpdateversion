@extends('layouts.admin')

@section('content')
    <div class="page-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="breadcrumb__content">
                        <div class="breadcrumb__content__left">
                            <div class="breadcrumb__title">
                                <h2>{{__('Add SMS Template')}}</h2>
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
                            <h2>{{__('Add SMS Template')}}</h2>
                        </div>
                        <form action="{{route('sms-template.store')}}" method="post">
                            @csrf
                            <div class="form-group mb-3">
                                <label>{{__('Name')}} <span class="text-danger">*</span></label>
                                <input type="text" name="name" value="{{old('name')}}" class="form-control" required>
                                @error('name')<span class="text-danger">{{$message}}</span>@enderror
                            </div>
                            <div class="form-group mb-3">
                                <label>{{__('Body')}} <span class="text-danger">*</span></label>
                                <textarea name="body" class="form-control" rows="5" required>{{old('body')}}</textarea>
                                @error('body')<span class="text-danger">{{$message}}</span>@enderror
                            </div>
                            <div class="form-group mb-3">
                                <label>{{__('Status')}}</label>
                                <select name="status" class="form-control">
                                    <option value="1" {{old('status', 1) == 1 ? 'selected' : ''}}>{{__('Active')}}</option>
                                    <option value="0" {{old('status') == 0 ? 'selected' : ''}}>{{__('Inactive')}}</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <button type="submit" class="btn btn-primary">{{__('Save')}}</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection 