<?php

require_once 'vendor/autoload.php';

use GuzzleHttp\Client;

// Load environment variables
$envFile = '.env';
if (file_exists($envFile)) {
    $lines = file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        if (strpos($line, '=') !== false && strpos($line, '#') !== 0) {
            list($key, $value) = explode('=', $line, 2);
            $_ENV[trim($key)] = trim($value);
        }
    }
}

// Get Teams credentials
$clientId = trim($_ENV['TEAMS_CLIENT_ID'] ?? '', '"');
$clientSecret = trim($_ENV['TEAMS_CLIENT_SECRET'] ?? '', '"');
$tenantId = trim($_ENV['TEAMS_TENANT_ID'] ?? '', '"');

echo "Testing Teams User ID...\n";
echo "Client ID: " . ($clientId ? 'Set' : 'Not set') . "\n";
echo "Client Secret: " . ($clientSecret ? 'Set' : 'Not set') . "\n";
echo "Tenant ID: " . ($tenantId ? 'Set' : 'Not set') . "\n\n";

if (!$clientId || !$clientSecret || !$tenantId) {
    echo "Missing credentials. Please set TEAMS_CLIENT_ID, TEAMS_CLIENT_SECRET, and TEAMS_TENANT_ID in your .env file.\n";
    exit(1);
}

try {
    // Get access token
    $client = new Client();
    $url = "https://login.microsoftonline.com/{$tenantId}/oauth2/v2.0/token";
    
    $response = $client->post($url, [
        'form_params' => [
            'client_id' => $clientId,
            'client_secret' => $clientSecret,
            'scope' => 'https://graph.microsoft.com/.default',
            'grant_type' => 'client_credentials',
        ],
    ]);
    
    $body = json_decode($response->getBody(), true);
    $accessToken = $body['access_token'];
    
    echo "✓ Access token obtained successfully\n\n";
    
    // Test different user ID formats
    $testUsers = [
        'ranjeet.kumar@indiaivf.in',
        'ranjeet@ranjeetkumarindiaivf.onmicrosoft.com',
        'ranjeet.kumar@ranjeetkumarindiaivf.onmicrosoft.com',
        'ranjeetkumarindiaivf.onmicrosoft.com',
        'ranjeet.kumar_indiaivf.in#EXT#@ranjeetkumarindiaivf.onmicrosoft.com'
    ];
    
    echo "Testing user IDs:\n";
    echo str_repeat('-', 50) . "\n";
    
    foreach ($testUsers as $user) {
        echo "Testing: {$user}\n";
        
        try {
            // Clean the user ID
            $cleanUser = trim($user);
            if (strpos($cleanUser, '#EXT#') !== false) {
                $parts = explode('#EXT#', $cleanUser);
                $cleanUser = $parts[0];
            }
            $cleanUser = str_replace('_', '.', $cleanUser);
            $cleanUser = preg_replace('/[^a-zA-Z0-9@.-]/', '', $cleanUser);
            
            echo "  Cleaned to: {$cleanUser}\n";
            
            $response = $client->get("https://graph.microsoft.com/v1.0/users/{$cleanUser}", [
                'headers' => [
                    'Authorization' => "Bearer {$accessToken}",
                    'Content-Type' => 'application/json',
                ],
            ]);
            
            $userData = json_decode($response->getBody(), true);
            echo "  ✓ SUCCESS: {$userData['displayName']} ({$userData['userPrincipalName']})\n";
            
        } catch (\Exception $e) {
            echo "  ✗ ERROR: " . $e->getMessage() . "\n";
        }
        
        echo "\n";
    }
    
} catch (\Exception $e) {
    echo "Error: " . $e->getMessage() . "\n";
} 