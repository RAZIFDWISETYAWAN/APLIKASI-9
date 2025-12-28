# Quick Testing Guide - Registration Flow

## Prerequisites
1. Laravel backend running on `127.0.0.1:8000`
2. Database configured and migrated
3. `/api/register` endpoint implemented
4. Flutter app configured to use `http://10.0.2.2:8000/api` (already done)

## Backend API Endpoint (Laravel)

```php
POST /api/register

Request (multipart/form-data):
- phone: string (e.g., "+62812345678")
- password: string
- name: string
- birth_date: string (YYYY-MM-DD)
- gender: string (male|female|non-binary)
- interested_in: string (women|men|everyone)
- photos[]: files (2+)

Response (201 Created):
{
    "success": true,
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
    "message": "Registration successful"
}

Error Response (400/422):
{
    "success": false,
    "message": "Phone number already registered"
}
```

## Flutter App - How to Test

### 1. Start the App
```bash
cd d:\1PRAKTIKRAJIB\w3dating_app-main
flutter run
```

### 2. Tap "Create Account" on Onboarding
Navigates to auth_page.dart

### 3. Fill in Phone & Password
- Select country code (default: Indonesia +62)
- Enter phone: 812345678
- Enter password: Test@123

### 4. Tap Register Button
- Expected: Navigate to `/enter_name`
- Check: Phone and password stored in RegisterState

### 5. Enter Name
- Type: "John Doe"
- Tap Next
- Expected: Navigate to `/enter_birth_date`

### 6. Select Birth Date
- Tap date picker
- Select: 1990-01-15 (or any date >= 18 years ago)
- Tap Next
- Expected: Navigate to `/select_gender`

### 7. Select Gender
- Tap one option: "Male" / "Female" / "Other"
- Tap Next
- Expected: Navigate to `/select_interested_in`

### 8. Select Interested In
- Tap one option: "Women" / "Men" / "Everyone"
- Tap Next
- Expected: Navigate to `/recent_pics`

### 9. Select Photos
- Tap on 2+ image boxes
- Select images from gallery
- Tap Next
- Expected: 
  - API call to POST /api/register
  - Backend receives all 7 fields + photos
  - Token saved to SharedPreferences
  - Navigate to /home

## Debugging

### Check RegisterState Content
Add this to the end of each page's onPressed:
```dart
print('RegisterState: ${RegisterState.instance.data}');
print('Phone: ${RegisterState.instance.data.phone}');
print('Name: ${RegisterState.instance.data.name}');
print('Birth Date: ${RegisterState.instance.data.birthDate}');
print('Gender: ${RegisterState.instance.data.gender}');
print('Interested In: ${RegisterState.instance.data.interestedIn}');
print('Photos: ${RegisterState.instance.data.photos.length}');
```

### Check API Request/Response
Add to api_service.dart registerWithPhotos():
```dart
print('Request Fields:');
fields.forEach((key, value) {
  if (key != 'photos[]') print('  $key: $value');
});
print('Files count: ${files.length}');

// After response
print('Response: $response');
print('Response body: $responseBody');
```

### Common Issues

**Issue: "Registration failed" with no backend message**
- Check: recent_pics.dart correctly extracts res['message']
- Check: Backend returns proper error JSON

**Issue: Fields missing in backend request**
- Check: RegisterState.instance.data has all values before submit
- Print RegisterState content before API call

**Issue: Photos not uploading**
- Check: at least 2 photos selected
- Check: file paths are valid
- Check: MultipartRequest correctly adds photos[]

**Issue: Token not saved**
- Check: Backend returns 200 or 201 status
- Check: Backend returns token in response
- Check: UserSession.saveToken() working

**Issue: Age validation fails**
- Check: Selected date is >= 18 years old
- Check: _calculateAge() logic in enter_birth_date.dart

## File Locations

```
lib/welcome/
├── auth_page.dart              (entry, phone+password)
├── enter_name.dart             (NEW - name input)
├── enter_birth_date.dart       (birth date picker)
├── select_gender.dart          (NEW - gender picker)
├── select_interested_in.dart   (NEW - interested in picker)
├── recent_pics.dart            (photo upload + final submit)
├── register_data.dart          (data model)
└── register_state.dart         (singleton state holder)

lib/services/
└── api_service.dart            (registerWithPhotos method)

lib/
└── main.dart                   (routes configuration)
```

## Expected Flow Summary

```
Phone: +62812345678 ✓
Password: Test@123 ✓
Name: John Doe ✓
Birth Date: 1990-01-15 ✓
Gender: male ✓
Interested In: women ✓
Photos: 2 images ✓
    ↓
POST /api/register (multipart)
    ↓
Response: { "token": "...", "success": true }
    ↓
Save token to SharedPreferences
    ↓
Navigate to /home ✓
```

## Success Criteria

✓ Register form spans 6 screens (auth → name → birth_date → gender → interested → photos)
✓ Data persists across screens using RegisterState
✓ Single API call at the end with all fields
✓ Backend error messages displayed to user
✓ Token saved and app redirects to home
✓ No unused/obsolete register pages called
