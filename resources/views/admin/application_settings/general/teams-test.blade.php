@extends('layouts.admin')

@section('content')     
    <!-- Page content area start -->
    <div class="page-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-12">
                    <div class="breadcrumb__content">
                        <div class="breadcrumb__content__left">
                            <div class="breadcrumb__title">
                                <h2>{{ __('Teams Credentials Test') }}</h2>
                            </div>
                        </div>
                        <div class="breadcrumb__content__right">
                            <nav aria-label="breadcrumb">
                                <ul class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="{{route('admin.dashboard')}}">{{__('Dashboard')}}</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">{{ __(@$title) }}</li>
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
                    <div class="email-inbox__area bg-style">
                        <div class="item-top mb-30"><h2>{{ __(@$title) }}</h2></div>
                        
                        <!-- Configuration Status -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Configuration Status</h5>
                                    </div>
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <p><strong>Client ID:</strong> 
                                                    @if($configStatus['client_id'])
                                                        <span class="text-success">✓ Configured</span>
                                                    @else
                                                        <span class="text-danger">✗ Not configured</span>
                                                    @endif
                                                </p>
                                                <p><strong>Client Secret:</strong> 
                                                    @if($configStatus['client_secret'])
                                                        <span class="text-success">✓ Configured</span>
                                                    @else
                                                        <span class="text-danger">✗ Not configured</span>
                                                    @endif
                                                </p>
                                                <p><strong>Tenant ID:</strong> 
                                                    @if($configStatus['tenant_id'])
                                                        <span class="text-success">✓ Configured</span>
                                                    @else
                                                        <span class="text-danger">✗ Not configured</span>
                                                    @endif
                                                </p>
                                            </div>
                                            <div class="col-md-6">
                                                <p><strong>User ID:</strong> 
                                                    @if($configStatus['user_id'])
                                                        <span class="text-success">✓ Configured</span>
                                                    @else
                                                        <span class="text-danger">✗ Not configured</span>
                                                    @endif
                                                </p>
                                                <p><strong>Teams Status:</strong> 
                                                    @if($configStatus['teams_status'])
                                                        <span class="text-success">✓ Active</span>
                                                    @else
                                                        <span class="text-warning">⚠ Disabled</span>
                                                    @endif
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Credentials Test Result -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Credentials Test Result</h5>
                                    </div>
                                    <div class="card-body">
                                        @if($testResult['status'] === 'success')
                                            <div class="alert alert-success">
                                                <strong>✓ {{ $testResult['message'] }}</strong>
                                            </div>
                                        @else
                                            <div class="alert alert-danger">
                                                <strong>✗ {{ $testResult['message'] }}</strong>
                                            </div>
                                        @endif
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Test Meeting Creation -->
                        <div class="row mb-4">
                            <div class="col-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Test Meeting Creation</h5>
                                    </div>
                                    <div class="card-body">
                                        <p>Click the button below to create a test Teams meeting for tomorrow at 10:00 AM.</p>
                                        <button type="button" class="btn btn-primary" onclick="createTestMeeting()">
                                            Create Test Meeting
                                        </button>
                                        <div id="meetingResult" class="mt-3"></div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Troubleshooting Guide -->
                        <div class="row">
                            <div class="col-12">
                                <div class="card">
                                    <div class="card-header">
                                        <h5>Troubleshooting Guide</h5>
                                    </div>
                                    <div class="card-body">
                                        <h6>Common Issues:</h6>
                                        <ul>
                                            <li><strong>Invalid client:</strong> Check if your Client ID is correct and the app is registered in the correct tenant</li>
                                            <li><strong>Invalid client secret:</strong> Client secrets expire - create a new one in Azure portal</li>
                                            <li><strong>Insufficient privileges:</strong> Grant admin consent for the required permissions in Azure portal</li>
                                            <li><strong>User not found:</strong> Verify the user email exists in your Azure AD and has a Teams license</li>
                                        </ul>
                                        
                                        <h6>Required Azure Permissions:</h6>
                                        <ul>
                                            <li><code>OnlineMeetings.ReadWrite.All</code> - To create and manage meetings</li>
                                            <li><code>User.Read.All</code> - To read user information</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Page content area end -->
@endsection

@push('script')
<script>
function createTestMeeting() {
    const button = event.target;
    const originalText = button.innerHTML;
    
    button.innerHTML = 'Creating...';
    button.disabled = true;
    
    fetch('{{ route("admin.teams.create-test-meeting") }}', {
        method: 'POST',
        headers: {
            'X-CSRF-TOKEN': '{{ csrf_token() }}',
            'Content-Type': 'application/json',
        }
    })
    .then(response => response.json())
    .then(data => {
        const resultDiv = document.getElementById('meetingResult');
        
        if (data.status === 'success') {
            resultDiv.innerHTML = `
                <div class="alert alert-success">
                    <strong>✓ ${data.message}</strong><br>
                    <strong>Join URL:</strong> <a href="${data.join_url}" target="_blank">${data.join_url}</a>
                </div>
            `;
        } else {
            resultDiv.innerHTML = `
                <div class="alert alert-danger">
                    <strong>✗ ${data.message}</strong>
                </div>
            `;
        }
    })
    .catch(error => {
        const resultDiv = document.getElementById('meetingResult');
        resultDiv.innerHTML = `
            <div class="alert alert-danger">
                <strong>✗ Error: ${error.message}</strong>
            </div>
        `;
    })
    .finally(() => {
        button.innerHTML = originalText;
        button.disabled = false;
    });
}
</script>
@endpush 