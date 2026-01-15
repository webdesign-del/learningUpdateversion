<?php

namespace App\Http\Services;

use GuzzleHttp\Client;

class TeamsService
{
    public function getAccessToken()
    {
        $client = new Client();
        $url = 'https://login.microsoftonline.com/' . config('services.microsoft_teams.tenant_id') . '/oauth2/v2.0/token';

        $response = $client->post($url, [
            'form_params' => [
                'client_id' => config('services.microsoft_teams.client_id'),
                'client_secret' => config('services.microsoft_teams.client_secret'),
                'scope' => 'https://graph.microsoft.com/.default',
                'grant_type' => 'client_credentials',
            ],
        ]);

        $body = json_decode($response->getBody(), true);
        return $body['access_token'];
    }
    

    public function createMeeting($title, $startDate, $endDate)
    {       
        $accessToken = $this->getAccessToken();
        $client = new Client();

        $startDateTime = date('c', strtotime($startDate));
        $endDateTime = date('c', strtotime($endDate));

        // Get the user ID - try multiple sources
        $user = $this->getValidUserId();

        $response = $client->post("https://graph.microsoft.com/v1.0/users/{$user}/onlineMeetings", [
            'headers' => [
                'Authorization' => "Bearer $accessToken",
                'Content-Type' => 'application/json',
            ],
            'json' => [
                'startDateTime' => $startDateTime,
                'endDateTime' => $endDateTime,
                'subject' => $title,
            ],
        ]);

        $meeting = json_decode($response->getBody(), true);

        return [
            'joinUrl' => $meeting['joinUrl'],
        ];
    }

    /**
     * Get a valid user ID for Teams meetings
     * @return string
     */
    private function getValidUserId()
    {
        // Try to get from config first
        $userEmail = config('services.microsoft_teams.user_id');
        
        if (!empty($userEmail)) {
            $cleanEmail = $this->cleanUserId($userEmail);
            if (filter_var($cleanEmail, FILTER_VALIDATE_EMAIL)) {
                return $cleanEmail;
            }
        }
        
        // Try to get from authenticated user
        if (auth()->check()) {
            $userEmail = auth()->user()->email;
            if (filter_var($userEmail, FILTER_VALIDATE_EMAIL)) {
                return $userEmail;
            }
        }
        
        // Use a default user - this should be a valid user in your Azure AD
        return 'ranjeet.kumar@indiaivf.in';
    }

    /**
     * Get the current user's email for Teams meetings
     * @return string
     */
    public function getCurrentUserEmail()
    {
        // Try to get from config first
        $userEmail = config('services.microsoft_teams.user_id');
        
        if (!empty($userEmail)) {
            return $userEmail;
        }
        
        // Fallback to authenticated user
        if (auth()->check()) {
            return auth()->user()->email;
        }
        
        // Final fallback
        return 'ranjeet.kumar@indiaivf.in';
    }

    /**
     * Clean and format user ID for Microsoft Graph API
     * @param string $userId
     * @return string
     */
    private function cleanUserId($userId)
    {
        // Remove any special characters and encoding
        $userId = trim($userId);
        
        // If it's already in the correct format (user@domain.com), return as is
        if (filter_var($userId, FILTER_VALIDATE_EMAIL)) {
            return $userId;
        }
        
        // If it contains #EXT# or other special characters, extract the main part
        if (strpos($userId, '#EXT#') !== false) {
            // Extract the part before #EXT#
            $parts = explode('#EXT#', $userId);
            $userId = $parts[0];
        }
        
        // Replace underscores with dots if needed
        $userId = str_replace('_', '.', $userId);
        
        // Remove any remaining special characters
        $userId = preg_replace('/[^a-zA-Z0-9@.-]/', '', $userId);
        
        return $userId;
    }

    /**
     * Test if Teams credentials are working
     * @return array
     */
    public function testCredentials()
    {
        try {
            $accessToken = $this->getAccessToken();
            
            if ($accessToken) {
                return [
                    'status' => 'success',
                    'message' => 'Teams credentials are working correctly',
                    'has_token' => !empty($accessToken)
                ];
            } else {
                return [
                    'status' => 'error',
                    'message' => 'Failed to get access token',
                    'has_token' => false
                ];
            }
        } catch (\Exception $e) {
            return [
                'status' => 'error',
                'message' => 'Error testing credentials: ' . $e->getMessage(),
                'has_token' => false
            ];
        }
    }

    /**
     * Get Teams configuration status
     * @return array
     */
    public function getConfigurationStatus()
    {
        return [
            'client_id' => !empty(config('services.microsoft_teams.client_id')),
            'client_secret' => !empty(config('services.microsoft_teams.client_secret')),
            'tenant_id' => !empty(config('services.microsoft_teams.tenant_id')),
            'user_id' => !empty(config('services.microsoft_teams.user_id')),
            'teams_status' => get_option('teams_status', 0)
        ];
    }

    /**
     * Test and validate user ID
     * @return array
     */
    public function testUserId()
    {
        try {
            $accessToken = $this->getAccessToken();
            $client = new Client();
            
            // Test with different user ID formats
            $testUsers = [
                'ranjeet.kumar@indiaivf.in',
                'ranjeet@ranjeetkumarindiaivf.onmicrosoft.com',
                'ranjeet.kumar@ranjeetkumarindiaivf.onmicrosoft.com',
                config('services.microsoft_teams.user_id', '')
            ];
            
            $results = [];
            
            foreach ($testUsers as $user) {
                if (empty($user)) continue;
                
                try {
                    $cleanUser = $this->cleanUserId($user);
                    
                    // Try to create a test meeting to see if the user ID works
                    $startDateTime = date('c', strtotime('+1 hour'));
                    $endDateTime = date('c', strtotime('+2 hours'));
                    
                    $response = $client->post("https://graph.microsoft.com/v1.0/users/{$cleanUser}/onlineMeetings", [
                        'headers' => [
                            'Authorization' => "Bearer $accessToken",
                            'Content-Type' => 'application/json',
                        ],
                        'json' => [
                            'startDateTime' => $startDateTime,
                            'endDateTime' => $endDateTime,
                            'subject' => 'Test Meeting - User ID Validation',
                        ],
                    ]);
                    
                    $meetingData = json_decode($response->getBody(), true);
                    $results[] = [
                        'user' => $user,
                        'clean_user' => $cleanUser,
                        'status' => 'success',
                        'message' => 'Meeting created successfully',
                        'join_url' => $meetingData['joinUrl'] ?? 'N/A'
                    ];
                    
                    // Delete the test meeting
                    try {
                        $client->delete("https://graph.microsoft.com/v1.0/users/{$cleanUser}/onlineMeetings/{$meetingData['id']}", [
                            'headers' => [
                                'Authorization' => "Bearer $accessToken",
                            ],
                        ]);
                    } catch (\Exception $e) {
                        // Ignore deletion errors
                    }
                    
                } catch (\Exception $e) {
                    $results[] = [
                        'user' => $user,
                        'clean_user' => $cleanUser,
                        'status' => 'error',
                        'error' => $e->getMessage()
                    ];
                }
            }
            
            return [
                'status' => 'success',
                'results' => $results
            ];
            
        } catch (\Exception $e) {
            return [
                'status' => 'error',
                'message' => 'Error testing user IDs: ' . $e->getMessage()
            ];
        }
    }
}
