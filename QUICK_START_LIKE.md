# 🚀 QUICK START - SISTEM LIKE

## Step 1: Setup Database (1 menit)

```bash
cd d:\1PRAKTIKRAJIB\backend

# Reset database dengan struktur baru
php artisan migrate:fresh

# Buat test users (Alice, Bob, Charlie, Diana)
php create_test_users.php

# Tambah sample likes
php add_test_likes.php
```

**Expected Output**:
```
✓ 4 users created
✓ 4 likes created
✓ Bob received 3 likes
```

---

## Step 2: Test Backend (30 detik)

```bash
# Test API untuk Bob (yang dapat 3 likes)
php test_user_likes.php 2
```

**Expected Output**:
```
✓ Success! Bob received 3 like(s):
  ❤️ Like from Alice
  ❤️ Like from Charlie  
  ⭐ Super Like from Diana
```

---

## Step 3: Run Laravel Server

```bash
# Terminal baru
cd d:\1PRAKTIKRAJIB\backend
php artisan serve
```

Server berjalan di: `http://localhost:8000`

---

## Step 4: Run Flutter App

```bash
# Terminal baru
cd d:\1PRAKTIKRAJIB\w3dating_app-main
flutter run
```

---

## Step 5: Test di App

### Login sebagai Bob:
- Phone: `081234567891`
- Password: `password123`

### Buka halaman "Liked You":
✅ Harus muncul 3 profil: Alice, Charlie, Diana

### Test Filter:
- Tab "All" → 3 profil
- Tab "Likes" → 2 profil (Alice, Charlie)
- Tab "Super Likes" → 1 profil (Diana)

### Test Delete:
1. Long-press kartu profil
2. Confirm delete
3. Profil hilang instant ✓

---

## Step 6: Test Real-time

### Login sebagai Alice di device lain:
- Phone: `081234567890`
- Password: `password123`

### Di Home screen Alice:
1. Like profil Bob
2. Kembali ke device Bob
3. Pull-to-refresh "Liked You"
4. Profil Alice bertambah ✓

---

## 🎯 Success Criteria

✅ Backend API response 200
✅ "Liked You" menampilkan profil user lain
✅ Filter tabs berfungsi
✅ Delete like langsung update UI
✅ Real-time refresh setelah like
✅ No errors di console

---

## 📊 Test Users

| Name | Phone | Password | ID |
|------|-------|----------|-----|
| Alice | 081234567890 | password123 | 1 |
| Bob | 081234567891 | password123 | 2 |
| Charlie | 081234567892 | password123 | 3 |
| Diana | 081234567893 | password123 | 4 |

---

## 🐛 Quick Debug

### Backend not responding?
```bash
cd d:\1PRAKTIKRAJIB\backend
php artisan serve
```

### Flutter error?
```bash
cd d:\1PRAKTIKRAJIB\w3dating_app-main
flutter clean
flutter pub get
flutter run
```

### Data kosong?
```bash
cd d:\1PRAKTIKRAJIB\backend
php create_test_users.php
php add_test_likes.php
```

---

**Total Time**: ~5 menit  
**Difficulty**: ⭐ Easy
