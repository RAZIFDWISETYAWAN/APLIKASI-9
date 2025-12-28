# 📱 Social Feed Feature - Explore Page

Dokumentasi lengkap untuk fitur Social Feed yang telah menggantikan promo cards pada halaman Explore.

## 🎯 Overview

Halaman Explore kini memiliki dua section utama:
- **Stories Bar**: Horizontal scrollable dengan avatar user yang memiliki gradient border
- **Feed**: Vertical list posts dengan like & comment functionality

---

## 📁 File Structure

```
lib/explore/
├── explore_screen.dart      # Main screen dengan Stories + Feed
├── post_model.dart          # Models: Post, Story
├── stories_bar.dart         # Widget untuk horizontal stories
└── feed_post.dart           # Widget untuk individual post
```

---

## 🔧 Models

### Post Model
```dart
class Post {
  final String id;                    // Unique identifier
  final String userName;              // User's display name
  final String userAvatar;            // User's avatar URL
  final String? image;                // Optional post image
  final String caption;               // Post text content
  int likes;                          // Like counter
  List<String> comments;              // Comments list
  final DateTime timestamp;           // Post creation time
}
```

### Story Model
```dart
class Story {
  final String id;                    // Unique identifier
  final String userName;              // User's name
  final String userAvatar;            // User's avatar URL
  final List<String> images;          // Story images
  final DateTime timestamp;           // Story creation time
  bool isViewed;                      // View status
}
```

---

## 🎨 UI Components

### 1. StoriesBar (stories_bar.dart)
**Features:**
- Horizontal scrollable ListView
- Gradient border (purple → pink) untuk unviewed stories
- Gray border untuk viewed stories
- User avatar di tengah
- User name di bawah avatar
- Tap untuk membuka story

```dart
StoriesBar(
  stories: _stories,
  onStoryTap: _handleStoryTap,
)
```

### 2. FeedPost (feed_post.dart)
**Features:**
- User avatar + name + timestamp
- Optional post image
- Caption text
- Like & Comment counters
- Like button (❤️ icon)
- Comment button (💬 icon)
- Comments preview (max 2 comments)

```dart
FeedPost(
  post: _posts[index],
  onLike: _handleLike,
  onComment: _handleComment,
)
```

---

## ⚡ Functionality

### Like Feature
```dart
void _handleLike(Post post) {
  setState(() {
    final index = _posts.indexWhere((p) => p.id == post.id);
    if (index != -1) {
      _posts[index] = post.copyWith(likes: post.likes + 1);
    }
  });
}
```
- Menambah counter likes +1
- Update UI secara real-time

### Comment Feature
```dart
void _handleComment(Post post) {
  showModalBottomSheet(
    // Opens comment input sheet
  );
}
```
- Bottom sheet input untuk menambah comment
- Preview comments yang sudah ada
- Add comment dengan send button
- Automatic close setelah comment ditambah

### Story Tap Handler
```dart
void _handleStoryTap(Story story) {
  // Mark story as viewed
  // Show SnackBar notification
}
```
- Menandai story sebagai viewed
- Ubah border dari gradient menjadi gray

---

## 📊 Dummy Data

**10 Stories:**
- Setiap story memiliki unique avatar dari Unsplash
- Mix dari viewed dan unviewed stories
- Timestamp dalam hitungan jam

**5 Posts:**
- Mix of caption styles (emoji, mentions, hashtags)
- Varying likes counts (98 - 312)
- Comments preview (1-3 comments per post)
- Realistic timestamps

---

## 🎨 Dark Theme Consistency

Seluruh UI konsisten dengan dark theme app:
- Background: `Theme.of(context).scaffoldBackgroundColor` (dark gray)
- Text: White & white70
- Accents: Purple & Pink gradient
- Icons: Red (like), Blue (comment)

---

## 📱 Responsive Layout

```
Scaffold
 ├─ AppBar (dengan back button)
 └─ Column
    ├─ StoriesBar (height: 110)
    ├─ Divider (white12)
    └─ Expanded(
         ListView.builder(
           ├─ FeedPost #1
           ├─ FeedPost #2
           ├─ FeedPost #3
           ├─ FeedPost #4
           └─ FeedPost #5
         )
       )
 └─ BottomNavigationBar
```

---

## 🚀 Future Enhancements

Untuk production, tambahkan:

1. **Backend Integration**
   - Fetch stories dari API
   - Fetch posts dengan pagination
   - Real-time like & comment updates

2. **User Upload**
   - Image picker untuk upload post
   - Story camera feature
   - Text/caption input

3. **Advanced Features**
   - Real-time notifications untuk comments
   - Like animations
   - User mention (@username)
   - Hashtag support
   - Share post functionality

4. **Performance**
   - Lazy loading untuk images
   - Pagination untuk infinite scroll
   - Caching untuk viewed stories

---

## 📝 State Management

Current implementation menggunakan `StatefulWidget` dengan `setState()`.
Untuk app besar, pertimbangkan:
- **Provider** untuk state management
- **BLoC** untuk business logic
- **Riverpod** untuk reactive programming

---

## 🔄 Data Flow

```
ExploreScreen (StatefulWidget)
  ├─ _posts (List<Post>)
  ├─ _stories (List<Story>)
  └─ Controllers
      └─ _commentController

Interactions:
  ├─ Like → _handleLike() → setState() → update likes
  ├─ Comment → _handleComment() → showModalBottomSheet()
  └─ Story Tap → _handleStoryTap() → mark as viewed
```

---

## 💡 Tips & Best Practices

1. **Image Loading:**
   - Gunakan `errorBuilder` untuk fallback UI
   - Optimize image URLs dengan sizing parameters

2. **Performance:**
   - Stories bar menggunakan lazy loading (horizontal scroll)
   - Feed menggunakan ListView.builder untuk efficiency

3. **UX:**
   - Timestamps diformatkan user-friendly (now, 2h ago, etc)
   - Visual feedback untuk liked/commented posts
   - Smooth transitions & animations

---

**Terakhir diupdate:** 28 Desember 2025
