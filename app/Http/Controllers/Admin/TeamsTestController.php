<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Services\TeamsService;
use Illuminate\Http\Request;

class TeamsTestController extends Controller
{
    public function testTeamsCredentials()
    {
        $teamsService = new TeamsService();
        
        $configStatus = $teamsService->getConfigurationStatus();
        $testResult = $teamsService->testCredentials();
        
        $data = [
            'title' => 'Teams Credentials Test',
            'navApplicationSettingParentActiveClass' => 'mm-active',
            'subNavGlobalSettingsActiveClass' => 'mm-active',
            'configStatus' => $configStatus,
            'testResult' => $testResult
        ];
        
        return view('admin.application_settings.general.teams-test', $data);
    }
    
    public function createTestMeeting()
    {
        try {
            $teamsService = new TeamsService();
            
            // Create a test meeting for tomorrow
            $startDate = date('Y-m-d H:i:s', strtotime('+1 day 10:00:00'));
            $endDate = date('Y-m-d H:i:s', strtotime('+1 day 11:00:00'));
            
            $meeting = $teamsService->createMeeting(
                'Test Meeting - ' . date('Y-m-d H:i:s'),
                $startDate,
                $endDate
            );
            
            return response()->json([
                'status' => 'success',
                'message' => 'Test meeting created successfully',
                'join_url' => $meeting['joinUrl']
            ]);
            
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Failed to create test meeting: ' . $e->getMessage()
            ], 500);
        }
    }
    
    public function testUserId()
    {
        try {
            $teamsService = new TeamsService();
            $result = $teamsService->testUserId();
            
            return response()->json($result);
            
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Error testing user ID: ' . $e->getMessage()
            ], 500);
        }
    }
} 