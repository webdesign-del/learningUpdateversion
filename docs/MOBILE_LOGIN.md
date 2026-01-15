# Mobile Number Login Functionality

This document explains how mobile number login works in the learning management system.

## Overview

The system supports dual authentication methods:
- **Email Login**: Traditional email-based authentication
- **Mobile Number Login**: Phone number-based authentication

## How It Works

### 1. Frontend Input
- The login form accepts both email and mobile number in the same input field
- Label: "Email or Phone"
- Placeholder: "Type your email or phone number"
- JavaScript automatically formats mobile numbers for better user experience

### 2. Backend Processing
The login controller automatically detects the input type:

```php
$input = $request->input('email');
$field = 'email';

if (filter_var($input, FILTER_VALIDATE_EMAIL)) {
    $field = 'email';
} elseif (is_numeric($input)) {
    $field = 'mobile_number';
    // Clean and validate mobile number
    $input = preg_replace('/[^0-9]/', '', $input);
    
    if (strlen($input) < 10 || strlen($input) > 15) {
        return error('Please enter a valid mobile number');
    }
}
```

### 3. Database Fields
The `users` table contains:
- `mobile_number`: Stores the mobile number (unique)
- `area_code`: Stores country code (optional)
- `phone_number`: Legacy field (also stores mobile number)

### 4. Validation Rules
- Mobile numbers must be 10-15 digits
- Non-numeric characters are automatically removed
- Format validation ensures proper length

## Supported Formats

### Mobile Number Input Examples:
- `1234567890` (raw number)
- `123-456-7890` (formatted)
- `+1-234-567-8901` (with country code)
- `(123) 456-7890` (with parentheses)

### Email Input Examples:
- `user@example.com`
- `test.user@domain.co.uk`

## API Support

The mobile number login is also supported via API endpoints:

```json
POST /api/login
{
    "email": "1234567890",
    "password": "userpassword"
}
```

## Error Messages

### Specific Error Messages:
- **Invalid mobile number**: "Please enter a valid mobile number"
- **Invalid mobile/password**: "Invalid mobile number or password"
- **Invalid email/password**: "Invalid email or password"
- **Invalid format**: "Please enter a valid email or mobile number"

## Testing

Run the mobile number login tests:

```bash
php artisan test tests/Feature/MobileNumberLoginTest.php
```

## Configuration

### Environment Variables:
- No additional configuration required
- Mobile number login is enabled by default

### Database Requirements:
- Ensure `mobile_number` field exists in `users` table
- Field should be unique and nullable

## Security Considerations

1. **Input Sanitization**: All mobile numbers are cleaned of non-numeric characters
2. **Length Validation**: Prevents extremely short or long numbers
3. **Unique Constraint**: Mobile numbers must be unique per user
4. **Rate Limiting**: Standard login rate limiting applies

## User Experience Features

1. **Auto-formatting**: JavaScript formats mobile numbers as user types
2. **Flexible Input**: Accepts various mobile number formats
3. **Clear Labels**: Form clearly indicates both email and phone are accepted
4. **Helpful Messages**: Specific error messages for different scenarios

## Troubleshooting

### Common Issues:

1. **Mobile number not recognized**
   - Ensure mobile number is stored in `mobile_number` field
   - Check for leading zeros or country codes

2. **Format validation errors**
   - Mobile number must be 10-15 digits after cleaning
   - Remove any special characters manually if needed

3. **Duplicate mobile numbers**
   - Each mobile number can only be used by one user
   - Check for existing users with same mobile number

### Debug Steps:

1. Check database for mobile number format
2. Verify user has associated student/instructor record
3. Ensure user status is approved (not pending/blocked)
4. Check authentication logs for specific errors 