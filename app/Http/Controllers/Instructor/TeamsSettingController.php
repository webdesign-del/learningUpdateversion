<?php

namespace App\Http\Controllers\Instructor;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TeamsSettingController extends Controller
{
    public function teamsSetting()
    {
        $data['title'] = 'Teams Settings';
        $data['navApplicationSettingParentActiveClass'] = 'mm-active';
        $data['subNavGlobalSettingsActiveClass'] = 'mm-active';         
        $data['navTeamsSettingActiveClass'] = 'active';
        $data['teams_status'] = get_option('teams_status');
        $data['teams_client_id'] = get_option('teams_client_id');
        $data['teams_client_secret'] = get_option('teams_client_secret');
        $data['teams_redirect_url'] = get_option('teams_redirect_url');
        return view('instructor.teams-setting', $data);
    }   

    public function teamsSettingUpdate(Request $request)
    {
        // Validate input
        $request->validate([
            'teams_status' => 'required|in:0,1',
            'teams_client_id' => 'required|string',
            'teams_client_secret' => 'required|string',
            'teams_redirect_url' => 'required|url',
        ]);

        // Save each setting to the settings table
        $settings = [
            'teams_status' => $request->teams_status,
            'teams_client_id' => $request->teams_client_id,
            'teams_client_secret' => $request->teams_client_secret,
            'teams_redirect_url' => $request->teams_redirect_url,
        ];

        foreach ($settings as $key => $value) {
            DB::table('settings')->updateOrInsert(
                ['option_key' => $key],
                ['option_value' => $value]
            );
        }
        $this->showToastrMessage('success', 'Successfully Updated');    
        return redirect()->back();
    }

    public function redirectToTeams()
    {
        $clientId = config('services.microsoft_teams.client_id');
        $redirectUri = route('instructor.teams.callback');
        $scopes = 'offline_access user.read openid online_meetings.readwrite';
        $authUrl = "https://login.microsoftonline.com/common/oauth2/v2.0/authorize?" . http_build_query([
            'client_id' => $clientId,
            'response_type' => 'code',
            'redirect_uri' => $redirectUri,
            'response_mode' => 'query',
            'scope' => $scopes,
            'state' => csrf_token(),
        ]);
        return redirect($authUrl);
    }

    public function handleTeamsCallback(Request $request)
    {
        // Exchange code for token, store in DB for the instructor
        // Use Guzzle or Http client to POST to https://login.microsoftonline.com/common/oauth2/v2.0/token
        // Save access_token and refresh_token for the instructor
    }
}