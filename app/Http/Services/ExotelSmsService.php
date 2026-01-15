<?php

namespace App\Http\Services;

use Illuminate\Support\Facades\Http;

/**
 * Service for sending SMS via Exotel API.
 */
class ExotelSmsService
{
    /**
     * Send an SMS using Exotel API.
     *
     * @param string $to   The recipient's phone number (with country code)
     * @param string $body The SMS message body
     * @return bool        True if sent successfully, false otherwise
     */
    public function sendSms($to, $body)
    {
        $sid = config('services.exotel.sid');
        $token = config('services.exotel.token');
        $from = config('services.exotel.from');
        if (!$sid || !$token || !$from) {
            // Credentials not set
            return false;
        }
        try {
            $response = Http::withBasicAuth($sid, $token)
                ->asForm()
                ->post("https://api.exotel.com/v1/Accounts/{$sid}/Sms/send.json", [
                    'From' => $from,
                    'To' => $to,
                    'Body' => $body,
                ]);
            return $response->successful();
        } catch (\Exception $e) {
            // Optionally log the error
            return false;
        }
    }
} 