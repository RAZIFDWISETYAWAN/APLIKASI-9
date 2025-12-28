# Panduan Setup Koneksi Flutter dengan Laravel Backend

## Setup Laravel Backend

### 1. Konfigurasi Database
Database sudah dikonfigurasi untuk menggunakan database `datting`:
- File: `.env`
- Database: `datting`
- Host: `127.0.0.1`
- Port: `3306`
- Username: `root`
- Password: (kosong)

### 2. Menjalankan Laravel Backend

Buka terminal dan jalankan perintah berikut di folder `backend`:

```bash
# Install dependencies (jika belum)
composer install

# Generate application key (jika belum)
php artisan key:generate

# Jalankan migrasi database
php artisan migrate

# Jalankan server Laravel
php artisan serve
```

Server akan berjalan di `http://127.0.0.1:8000`

## Setup Flutter App

### 1. Install Dependencies

Buka terminal dan jalankan di folder `w3dating_app-main`:

```bash
flutter pub get
```

### 2. Konfigurasi URL API

Edit file `lib/services/api_config.dart` sesuai dengan perangkat yang digunakan:

**Untuk Android Emulator:**
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

**Untuk iOS Simulator:**
```dart
static const String baseUrl = 'http://localhost:8000/api';
```

**Untuk Physical Device:**
```dart
static const String baseUrl = 'http://YOUR_COMPUTER_IP:8000/api';
```
(Ganti YOUR_COMPUTER_IP dengan IP komputer Anda di jaringan lokal)

### 3. Contoh Penggunaan API Service

```dart
import 'package:w3dating_app/services/api_service.dart';

// Inisialisasi service
final apiService = ApiService();

// Register user
final registerResult = await apiService.register(
  name: 'John Doe',
  email: 'john@example.com',
  password: 'password123',
  passwordConfirmation: 'password123',
);

// Login user
final loginResult = await apiService.login(
  email: 'john@example.com',
  password: 'password123',
);

// Get current user
final currentUser = await apiService.getCurrentUser();

// Get all users
final users = await apiService.getUsers();

// Logout
final logoutResult = await apiService.logout();
```

## API Endpoints yang Tersedia

### Public Endpoints (Tidak perlu authentication):
- `POST /api/register` - Register user baru
- `POST /api/login` - Login user

### Protected Endpoints (Perlu authentication token):
- `POST /api/logout` - Logout user
- `GET /api/me` - Get current user
- `GET /api/users` - Get all users
- `GET /api/users/{id}` - Get user by ID
- `PUT /api/users/{id}` - Update user

## Testing API

### Cara 1: Menggunakan Terminal

```bash
# Test register
curl -X POST http://127.0.0.1:8000/api/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","password":"password123","password_confirmation":"password123"}'

# Test login
curl -X POST http://127.0.0.1:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'
```

### Cara 2: Langsung dari Flutter
Buat halaman test atau gunakan existing login page untuk mencoba koneksi.

## Troubleshooting

### Error: Connection Refused
- Pastikan Laravel server berjalan (`php artisan serve`)
- Pastikan URL di `api_config.dart` sesuai dengan device/emulator

### Error: CORS
- CORS sudah dikonfigurasi di Laravel untuk menerima semua origin

### Error: Token Mismatch
- Pastikan menggunakan Bearer token di header
- Token disimpan otomatis setelah login/register

### Error: Database Connection
- Pastikan MySQL/MariaDB berjalan
- Pastikan database `datting` sudah dibuat
- Jalankan `php artisan migrate` untuk membuat tabel
