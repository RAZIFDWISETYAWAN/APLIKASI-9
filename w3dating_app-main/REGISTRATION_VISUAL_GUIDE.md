# Registration Flow - Visual Guide

## Complete Page Navigation Diagram

```
                        ┌─────────────────────────────────────────┐
                        │      ONBOARDING PAGE                    │
                        │   [Create Account Button]               │
                        └────────────────┬────────────────────────┘
                                         │
                                         ▼
                        ┌─────────────────────────────────────────┐
                        │    AUTH PAGE (auth_page.dart)           │
                        │  Input: Phone + Password                │
                        │  Validation: Non-empty fields           │
                        │  Action: Store in RegisterState         │
                        │  RegisterState.data.phone = "+62..."   │
                        │  RegisterState.data.password = "..."   │
                        └────────────────┬────────────────────────┘
                                         │
                                         ▼
                        ┌─────────────────────────────────────────┐
                        │   ENTER NAME PAGE (enter_name.dart)     │
                        │  Input: Name                            │
                        │  Validation: Non-empty                  │
                        │  Action: Save name                      │
                        │  RegisterState.data.name = "John Doe"  │
                        └────────────────┬────────────────────────┘
                                         │
                                         ▼
                        ┌─────────────────────────────────────────┐
                        │  ENTER BIRTH DATE                       │
                        │  (enter_birth_date.dart)                │
                        │  Input: Date picker                     │
                        │  Validation: Age >= 18                  │
                        │  Action: Save birth date (ISO format)   │
                        │  RegisterState.data.birthDate =         │
                        │    "1990-01-15"                         │
                        └────────────────┬────────────────────────┘
                                         │
                                         ▼
                        ┌─────────────────────────────────────────┐
                        │   SELECT GENDER PAGE                    │
                        │  (select_gender.dart)                   │
                        │  Options: Male / Female / Other         │
                        │  Radio buttons                          │
                        │  Validation: Option selected            │
                        │  Action: Save gender (lowercase)        │
                        │  RegisterState.data.gender = "male"    │
                        └────────────────┬────────────────────────┘
                                         │
                                         ▼
                        ┌─────────────────────────────────────────┐
                        │  SELECT INTERESTED IN PAGE              │
                        │  (select_interested_in.dart)            │
                        │  Options: Women / Men / Everyone        │
                        │  Radio buttons                          │
                        │  Validation: Option selected            │
                        │  Action: Save preference (lowercase)    │
                        │  RegisterState.data.interestedIn =      │
                        │    "women"                              │
                        └────────────────┬────────────────────────┘
                                         │
                                         ▼
                        ┌─────────────────────────────────────────┐
                        │   RECENT PICS PAGE                      │
                        │   (recent_pics.dart)                    │
                        │  Input: 6 photo slots, pick 2+          │
                        │  Validation:                            │
                        │    ✓ Phone (non-empty)                  │
                        │    ✓ Password (non-empty)               │
                        │    ✓ Name (non-empty)                   │
                        │    ✓ Birth Date (set)                   │
                        │    ✓ Gender (selected)                  │
                        │    ✓ Interested In (selected)           │
                        │    ✓ Photos (2+)                        │
                        │  Action:                                │
                        │    RegisterState.data.photos = [...]    │
                        │    Call API registerWithPhotos()         │
                        └────────────────┬────────────────────────┘
                                         │
                    ┌────────────────────┼────────────────────────┐
                    │                    │                        │
            ✓ Success                    │                   ✗ Error
            (200/201)                    │           (400/422/Exception)
                    │                    │                        │
                    ▼                    │                        ▼
        ┌──────────────────────┐        │        ┌──────────────────────┐
        │  Save Token to      │        │        │  Show Error Message  │
        │  UserSession        │        │        │  in SnackBar         │
        │                     │        │        │  Stay on this page   │
        │  Token: "eyJ0..."  │        │        │  User can retry      │
        └──────────┬──────────┘        │        └──────────────────────┘
                   │                    │
                   ▼                    │
        ┌──────────────────────┐        │
        │  Navigate to /home   │        │
        │  HomeScreen          │        │
        │                      │        │
        │  Registration        │        │
        │  Complete! ✓         │        │
        └──────────────────────┘        │
                                        │
                                        ▼
                        ┌─────────────────────────────────────────┐
                        │   User sees error + stays on page       │
                        │   Can fix issue and resubmit            │
                        │   (e.g., backend validation failed)     │
                        └─────────────────────────────────────────┘
```

## RegisterState Data Structure Throughout Flow

```
┌─── STEP 1 (auth_page.dart) ────────────────────────────────────┐
│ RegisterState.data = {                                          │
│   phone: "+62812345678",      ✓ FILLED                         │
│   password: "Test@123",        ✓ FILLED                         │
│   name: "",                    ✗ EMPTY                          │
│   birthDate: "",               ✗ EMPTY                          │
│   gender: "",                  ✗ EMPTY                          │
│   interestedIn: "",            ✗ EMPTY                          │
│   photos: []                   ✗ EMPTY                          │
│ }                                                               │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 2 (enter_name.dart) ───────────────────────────────────┐
│ RegisterState.data = {                                          │
│   phone: "+62812345678",      ✓ FILLED                         │
│   password: "Test@123",        ✓ FILLED                         │
│   name: "John Doe",            ✓ FILLED                         │
│   birthDate: "",               ✗ EMPTY                          │
│   gender: "",                  ✗ EMPTY                          │
│   interestedIn: "",            ✗ EMPTY                          │
│   photos: []                   ✗ EMPTY                          │
│ }                                                               │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 3 (enter_birth_date.dart) ─────────────────────────────┐
│ RegisterState.data = {                                          │
│   phone: "+62812345678",      ✓ FILLED                         │
│   password: "Test@123",        ✓ FILLED                         │
│   name: "John Doe",            ✓ FILLED                         │
│   birthDate: "1990-01-15",     ✓ FILLED                         │
│   gender: "",                  ✗ EMPTY                          │
│   interestedIn: "",            ✗ EMPTY                          │
│   photos: []                   ✗ EMPTY                          │
│ }                                                               │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 4 (select_gender.dart) ────────────────────────────────┐
│ RegisterState.data = {                                          │
│   phone: "+62812345678",      ✓ FILLED                         │
│   password: "Test@123",        ✓ FILLED                         │
│   name: "John Doe",            ✓ FILLED                         │
│   birthDate: "1990-01-15",     ✓ FILLED                         │
│   gender: "male",              ✓ FILLED                         │
│   interestedIn: "",            ✗ EMPTY                          │
│   photos: []                   ✗ EMPTY                          │
│ }                                                               │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 5 (select_interested_in.dart) ──────────────────────────┐
│ RegisterState.data = {                                          │
│   phone: "+62812345678",      ✓ FILLED                         │
│   password: "Test@123",        ✓ FILLED                         │
│   name: "John Doe",            ✓ FILLED                         │
│   birthDate: "1990-01-15",     ✓ FILLED                         │
│   gender: "male",              ✓ FILLED                         │
│   interestedIn: "women",       ✓ FILLED                         │
│   photos: []                   ✗ EMPTY                          │
│ }                                                               │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 6 (recent_pics.dart - Select Photos) ──────────────────┐
│ RegisterState.data = {                                          │
│   phone: "+62812345678",      ✓ FILLED                         │
│   password: "Test@123",        ✓ FILLED                         │
│   name: "John Doe",            ✓ FILLED                         │
│   birthDate: "1990-01-15",     ✓ FILLED                         │
│   gender: "male",              ✓ FILLED                         │
│   interestedIn: "women",       ✓ FILLED                         │
│   photos: [File1, File2]       ✓ FILLED (2+ required)          │
│ }                                                               │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 7 (recent_pics.dart - Submit) ─────────────────────────┐
│ Validation: ALL 7 FIELDS PRESENT ✓                             │
│                                                                 │
│ API Call: POST /api/register (multipart)                       │
│                                                                 │
│ Request Body:                                                  │
│ {                                                              │
│   "phone": "+62812345678",                                     │
│   "password": "Test@123",                                      │
│   "name": "John Doe",                                          │
│   "birth_date": "1990-01-15",  [converted from birthDate]      │
│   "gender": "male",                                            │
│   "interested_in": "women",    [converted from interestedIn]   │
│   "photos[]": [File1, File2]                                   │
│ }                                                              │
└────────────────────────────────────────────────────────────────┘

┌─── STEP 8 (Backend Response) ──────────────────────────────────┐
│ Success Response (200/201):                                    │
│ {                                                              │
│   "success": true,                                             │
│   "token": "eyJ0eXAiOiJKV1QiLCJhbGc...",                      │
│   "message": "Registration successful"                        │
│ }                                                              │
│                                                                 │
│ Action:                                                        │
│   1. Extract token                                             │
│   2. Save to UserSession                                       │
│   3. Navigate to /home                                         │
│   4. Show success message                                      │
│                                                                 │
│ OR                                                              │
│                                                                 │
│ Error Response (400/422):                                      │
│ {                                                              │
│   "success": false,                                            │
│   "message": "Phone number already registered"                │
│ }                                                              │
│                                                                 │
│ Action:                                                        │
│   1. Extract error message                                     │
│   2. Show in SnackBar (red)                                    │
│   3. Stay on page, user can retry                              │
│                                                                 │
└────────────────────────────────────────────────────────────────┘
```

## Important Data Transformations

| Field | Input Format | Storage Format | API Send Format |
|-------|--------------|----------------|-----------------|
| phone | "+62 812345678" | "+62812345678" | "+62812345678" |
| password | "Test@123" | "Test@123" | "Test@123" |
| name | "John Doe" | "John Doe" | "John Doe" |
| birthDate | Selected via DatePicker | "1990-01-15" (ISO8601) | "birth_date": "1990-01-15" |
| gender | "Male" (UI) | "male" (lowercase) | "male" |
| interestedIn | "Women" (UI) | "women" (lowercase) | "interested_in": "women" |
| photos | File objects | File[] | multipart files |

## Key UI Patterns Used

All pages follow this structure:
```
┌────────────────────────────────┐
│  SAFE AREA                     │
│  ┌──────────────────────────┐  │
│  │ Back Arrow Button        │  │
│  └──────────────────────────┘  │
│                                │
│  ┌──────────────────────────┐  │
│  │  Title/Question          │  │
│  │                          │  │
│  │  Input Widget(s)         │  │
│  │  (TextField/Picker/      │  │
│  │   RadioButtons/Gallery)  │  │
│  │                          │  │
│  └──────────────────────────┘  │
│                                │
│  ┌──────────────────────────┐  │
│  │ [Next] Button (Pink)     │  │
│  │ Enabled: All validated   │  │
│  └──────────────────────────┘  │
└────────────────────────────────┘
```

Color Scheme:
- Background: `Theme.of(context).scaffoldBackgroundColor` (Dark)
- Primary Button: `Color(0xFFFF3F80)` (Pink)
- Disabled Button: `Colors.grey.shade700`
- Text: `Colors.white`, `Colors.white.withOpacity(0.8)`
- Borders: `Colors.white.withOpacity(0.2)`, `Colors.white.withOpacity(0.6)`
