# SISTEM LIKE - TESTING GUIDE

## Status: ✅ WORKING

### Backend Validation

#### Data di Database:
```
Like ID: 13
- From: User C (ID: 4)
- To: User B (ID: 3)
- Type: like
- Created: 2025-12-28 18:52:38
```

#### Endpoint Test:
```
GET http://localhost:8000/api/likes/received
Authorization: Bearer {token_user_B}

Response:
{
  "success": true,
  "data": [
    {
      "like_id": 13,
      "id": 4,
      "name": "c",
      "age": null,
      "photo": "http://localhost:8000/storage/user_photos/4/...",
      "location": null,
      "type": "like",
      "created_at": "2025-12-28T18:52:38+00:00"
    }
  ]
}
```

### Endpoints Available:

1. **POST /api/like** atau **POST /api/likes**
   - Body: `{ "to_user_id": 2, "type": "like" }` atau `{ "to_user_id": 2, "type": "superlike" }`
   - Response: `{ "success": true, "data": {...} }`

2. **GET /api/likes/received** ✨ NEW
   - Headers: `Authorization: Bearer {token}`
   - Response: List user yang like ke user login
   - Query: `SELECT users.* FROM likes JOIN users ON users.id = likes.from_user_id WHERE likes.to_user_id = {AUTH_USER}`

3. **GET /api/liked-you**
   - Headers: `Authorization: Bearer {token}`
   - Response: Same as /api/likes/received (alias)

4. **DELETE /api/likes/{id}**
   - Headers: `Authorization: Bearer {token}`
   - Response: `{ "success": true, "message": "Like removed" }`

### Flutter Integration:

#### 1. ApiService Methods:
```dart
// Method 1: New recommended endpoint
Future<List<LikedUser>> fetchLikedYou() async {
  final url = '$baseUrl/likes/received';
  // Returns list of users who liked me
}

// Method 2: Legacy endpoint (still works)
Future<List<LikedUser>> getLikedYouMe() async {
  final url = '$baseUrl/liked-you';
  // Returns same data
}
```

#### 2. LikedYouController:
```dart
class LikedYouController extends ChangeNotifier {
  List<LikedUser> _users = [];
  
  Future<void> refresh() async {
    _users = await ApiService().fetchLikedYou();
    notifyListeners(); // Auto update UI
  }
}
```

#### 3. Home Screen Integration:
```dart
void _onLike(HomeUser profile) async {
  await ApiService().sendLike(toUserId: userId, superLike: false);
  
  // ✨ PENTING: Refresh Liked You page
  LikedYouController.instance.refresh();
}
```

#### 4. Wishlist Screen:
```dart
class _WishlistScreenState extends State<WishlistScreen> {
  final _controller = LikedYouController.instance;
  
  @override
  void initState() {
    super.initState();
    _controller.addListener(_onControllerUpdate);
    _controller.refresh(); // Load data
  }
  
  void _onControllerUpdate() {
    if (mounted) setState(() {}); // Auto rebuild
  }
}
```

### Test Flow:

#### Scenario 1: User A likes User B
```
1. User A login di app
2. User A buka Home screen
3. User A tekan Like pada profil User B
4. POST /api/like dengan { "to_user_id": B_ID, "type": "like" }
5. LikedYouController.instance.refresh() dipanggil otomatis
6. User B login di device lain
7. User B buka halaman "Liked You"
8. Profil User A langsung muncul ✓
```

#### Scenario 2: Real-time Update
```
1. User B sudah buka halaman "Liked You" (kosong)
2. User A like User B dari device lain
3. User B pull-to-refresh halaman "Liked You"
4. Profil User A langsung muncul ✓
```

#### Scenario 3: Delete Like
```
1. User B buka halaman "Liked You"
2. User B tekan & tahan kartu profil User A
3. Confirmation dialog muncul
4. User B confirm delete
5. DELETE /api/likes/13
6. Profil User A hilang dari list ✓
7. UI update instant tanpa reload app
```

### Common Issues & Solutions:

#### Issue 1: "Liked You" page kosong padahal ada data likes
**Cause**: Token tidak valid atau user ID salah
**Solution**: 
- Pastikan token tersimpan dengan benar di SharedPreferences
- Cek console log: `GET http://localhost:8000/api/likes/received`
- Cek response status: harus 200

#### Issue 2: Data tidak update setelah like
**Cause**: `LikedYouController.instance.refresh()` tidak dipanggil
**Solution**: 
- Pastikan di Home screen ada `await LikedYouController.instance.refresh()` setelah like
- Import: `import 'package:w3dating_app/controllers/liked_you_controller.dart';`

#### Issue 3: Profile photo tidak muncul
**Cause**: User belum upload foto atau path storage salah
**Solution**:
- Cek `user_photos` table di database
- Pastikan folder `storage/app/public/user_photos` exist
- Run: `php artisan storage:link`

### Database Schema:

```sql
-- Tabel likes
CREATE TABLE likes (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  from_user_id BIGINT NOT NULL,
  to_user_id BIGINT NOT NULL,
  type ENUM('like', 'super_like') DEFAULT 'like',
  created_at TIMESTAMP,
  updated_at TIMESTAMP,
  
  FOREIGN KEY (from_user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (to_user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY unique_like (from_user_id, to_user_id)
);

-- Query untuk check data
SELECT 
  l.id as like_id,
  u1.full_name as from_user,
  u2.full_name as to_user,
  l.type,
  l.created_at
FROM likes l
JOIN users u1 ON u1.id = l.from_user_id
JOIN users u2 ON u2.id = l.to_user_id
ORDER BY l.created_at DESC;
```

### Debugging Commands:

```bash
# Check database likes
cd backend
php test_likes.php

# Test API endpoint
php test_api_endpoint.php

# Check routes
php artisan route:list --path=likes

# Clear cache
php artisan config:clear
php artisan cache:clear
```

### Expected Behavior:

✅ User A like User B → Profil User A muncul di "Liked You" milik User B
✅ SuperLike masuk ke tab "Super Likes"
✅ Regular Like masuk ke tab "Likes"
✅ Delete like → UI update instant
✅ Pull-to-refresh → Data terbaru dari server
✅ Real-time update tanpa restart app

---

**Last Updated**: December 29, 2025
**Status**: All systems operational ✅
