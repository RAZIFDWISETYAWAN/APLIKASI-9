# Registration Flow - Complete Update Summary

## Overview
The registration flow has been completely refactored to use a **centralized RegisterData model** with a **singleton RegisterState** that persists user data across multiple screens. The entire registration form data is submitted in a single multipart request at the end.

## Registration Flow Sequence

```
auth_page.dart
  ↓
  (User enters: phone + country code, password)
  ↓
  Stores in RegisterState.instance.data
  ↓
/enter_name
  ↓
  (User enters: name)
  ↓
/enter_birth_date
  ↓
  (User selects: birth date)
  ↓
/select_gender
  ↓
  (User selects: gender - Male/Female/Other)
  ↓
/select_interested_in
  ↓
  (User selects: interested in - Women/Men/Everyone)
  ↓
/recent_pics
  ↓
  (User selects: 2+ photos)
  ↓
  Final Submit → API /api/register (multipart)
  ↓
/home (on success)
```

## Data Model

### RegisterData (lib/welcome/register_data.dart)
```dart
class RegisterData {
  String phone = '';           // With country code (e.g., "+62812345678")
  String password = '';         // User password
  String name = '';             // Full name
  String birthDate = '';        // ISO8601 string (YYYY-MM-DD)
  String gender = '';           // "male", "female", "non-binary"
  String interestedIn = '';     // "women", "men", "everyone"
  List<File> photos = [];       // Image files (2+ required)
  
  void clear() { /* resets all fields */ }
}
```

### RegisterState (lib/welcome/register_state.dart)
Singleton pattern that maintains RegisterData across the entire registration flow.

```dart
class RegisterState {
  static final RegisterState _instance = RegisterState._internal();
  
  static RegisterState get instance => _instance;
  
  RegisterData data = RegisterData();
  
  void reset() => data.clear();
}
```

## Page Components

### 1. auth_page.dart (Login/Register Entry)
- Collects: **phone number (with country code)** and **password**
- On Register: 
  - Calls `RegisterState.instance.reset()`
  - Stores phone + password in RegisterState
  - Routes to `/enter_name`

### 2. enter_name.dart (NEW)
- Collects: **name**
- Action: Saves to `RegisterState.instance.data.name`
- Routes to: `/enter_birth_date`

### 3. enter_birth_date.dart
- Collects: **birth date**
- Validation: Age must be >= 18
- Action: Saves to `RegisterState.instance.data.birthDate` (ISO8601)
- Routes to: `/select_gender`

### 4. select_gender.dart (NEW)
- Collects: **gender** (Male/Female/Other)
- Options: Radio button selection
- Action: Saves to `RegisterState.instance.data.gender`
- Routes to: `/select_interested_in`

### 5. select_interested_in.dart (NEW)
- Collects: **interested in** (Women/Men/Everyone)
- Options: Radio button selection
- Action: Saves to `RegisterState.instance.data.interestedIn`
- Routes to: `/recent_pics`

### 6. recent_pics.dart (Photo Upload & Final Submit)
- Collects: **2+ photos**
- Validation:
  - Phone ✓
  - Password ✓
  - Name ✓
  - Birth date ✓
  - Gender ✓
  - Interested in ✓
  - At least 2 photos ✓
- Action on Submit:
  - Calls `ApiService.registerWithPhotos()`
  - Sends multipart POST with all fields
  - Displays backend error message in SnackBar
  - Routes to `/home` on success

## API Request

**POST** `/api/register`

### Multipart Form Fields
- `phone` (string): e.g., "+62812345678"
- `password` (string): User password
- `name` (string): Full name
- `birth_date` (string): ISO8601 format "YYYY-MM-DD"
- `gender` (string): "male", "female", or "non-binary"
- `interested_in` (string): "women", "men", or "everyone"
- `photos[]` (file): 2 or more image files

### Success Response
```json
{
  "success": true,
  "token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "message": "Registration successful"
}
```

### Error Response
```json
{
  "success": false,
  "message": "Email already exists"
}
```

Error message is displayed to user in SnackBar.

## Routes Configuration

Updated in `main.dart`:

```dart
'/enter_name': (ctx) => EnterNamePage(),
'/enter_birth_date': (ctx) => EnterBirthDate(),
'/select_gender': (ctx) => SelectGenderPage(),
'/select_interested_in': (ctx) => SelectInterestedInPage(),
'/recent_pics': (ctx) => RecentPicsPage(),
```

## Files Created/Updated

### Created
- `lib/welcome/enter_name.dart` - Name input page
- `lib/welcome/select_gender.dart` - Gender selection page
- `lib/welcome/select_interested_in.dart` - Interested in selection page

### Updated
- `lib/main.dart` - Added new routes and imports
- `lib/welcome/auth_page.dart` - Routes to `/enter_name` on register
- `lib/welcome/enter_birth_date.dart` - Routes to `/select_gender`
- `lib/welcome/recent_pics.dart` - Validates all fields, displays error messages
- `lib/services/api_service.dart` - Updated `registerWithPhotos()` signature

## Testing Checklist

- [ ] Register flow: auth → name → birth_date → gender → interested → photos
- [ ] All fields properly persist through RegisterState
- [ ] Backend receives all 7 fields + photos
- [ ] Token saved successfully on 200/201 response
- [ ] Error messages displayed from backend
- [ ] Redirect to /home on success
- [ ] Age validation (>= 18 years) works
- [ ] Minimum 2 photos required
- [ ] Country code properly included in phone

## Backend Expected Fields

Ensure Laravel `/api/register` endpoint accepts:
- `phone` - with country code
- `password` - plain text or hashed
- `name` - full name
- `birth_date` - YYYY-MM-DD format
- `gender` - "male"/"female"/"non-binary"
- `interested_in` - "women"/"men"/"everyone"
- `photos[]` - array of uploaded files

Returns: `{ "success": true, "token": "...", "message": "..." }`
