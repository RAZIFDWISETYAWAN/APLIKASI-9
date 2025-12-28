# 📊 Social Feed Architecture & Data Flow

## 🏗️ Component Architecture

```
ExploreScreen (StatefulWidget)
    │
    ├─ State Management
    │  ├─ _posts: List<Post>
    │  ├─ _stories: List<Story>
    │  └─ _commentController: TextEditingController
    │
    ├─ Methods
    │  ├─ _initializeDummyData()
    │  ├─ _handleLike(Post)
    │  ├─ _handleComment(Post)
    │  └─ _handleStoryTap(Story)
    │
    └─ UI (Column)
       ├─ AppBar
       ├─ StoriesBar
       │  └─ Story x 10
       │     └─ GestureDetector → _handleStoryTap()
       │
       ├─ Divider
       │
       └─ Expanded(ListView)
          └─ FeedPost x 5
             ├─ LikeButton → _handleLike()
             └─ CommentButton → _handleComment()
```

---

## 🔄 Data Flow Diagram

```
USER INTERACTION
│
├─ Tap Like Button
│  └─ onLike(post)
│     └─ ExploreScreen._handleLike()
│        └─ setState() {
│             _posts[index].likes++
│           }
│        └─ UI Rebuilds
│           └─ FeedPost widget updates counter
│
├─ Tap Comment Button
│  └─ onComment(post)
│     └─ ExploreScreen._handleComment()
│        └─ showModalBottomSheet()
│           ├─ Show comment input
│           └─ User types comment
│              └─ Tap Send Button
│                 └─ setState() {
│                      _posts[index].comments.add()
│                    }
│                 └─ Close bottom sheet
│                 └─ UI Rebuilds with new comment
│
└─ Tap Story Avatar
   └─ onStoryTap(story)
      └─ ExploreScreen._handleStoryTap()
         └─ setState() {
              _stories[index].isViewed = true
            }
         └─ UI Rebuilds
            └─ StoriesBar updates border
         └─ Show SnackBar
```

---

## 📱 Widget Tree

```
Scaffold
 │
 ├─ AppBar
 │  └─ [Back Button] [Explore Title]
 │
 ├─ SafeArea → Column
 │  │
 │  ├─ StoriesBar (SizedBox h:110)
 │  │  └─ ListView.builder
 │  │     └─ Padding
 │  │        └─ GestureDetector
 │  │           ├─ Avatar Container (w:80, h:80)
 │  │           │  └─ Gradient Border (unviewed)
 │  │           │     └─ CircleAvatar (viewed)
 │  │           │        └─ Image.network
 │  │           │
 │  │           └─ Text (username)
 │  │
 │  ├─ Divider
 │  ├─ SizedBox (h: 12)
 │  │
 │  └─ Expanded → ListView.builder
 │     └─ FeedPost
 │        │
 │        ├─ Card (color: grey.shade900)
 │        │  │
 │        │  ├─ Padding → Row (Header)
 │        │  │  ├─ Avatar (48x48)
 │        │  │  └─ Column
 │        │  │     ├─ Text (username)
 │        │  │     └─ Text (timestamp)
 │        │  │
 │        │  ├─ Image.network (post image)
 │        │  │
 │        │  ├─ Padding → Text (caption)
 │        │  │
 │        │  ├─ Padding → Row (counters)
 │        │  │  ├─ Text (likes)
 │        │  │  └─ Text (comments)
 │        │  │
 │        │  ├─ Divider
 │        │  │
 │        │  ├─ Padding → Row (Action Buttons)
 │        │  │  ├─ Expanded
 │        │  │  │  └─ GestureDetector
 │        │  │  │     └─ Row (❤️ Like)
 │        │  │  │
 │        │  │  ├─ Divider
 │        │  │  │
 │        │  │  └─ Expanded
 │        │  │     └─ GestureDetector
 │        │  │        └─ Row (💬 Comment)
 │        │  │
 │        │  └─ Padding → Column (Comments Preview)
 │        │     ├─ Divider
 │        │     ├─ Text (comment 1)
 │        │     ├─ Text (comment 2)
 │        │     └─ Text (View all...)
 │        │
 │        └─ [Next Post...]
 │
 └─ AppBottomNavigation
```

---

## 🎯 State Management Flow

### Initial State
```
ExploreScreen
  ├─ initState()
  │  └─ _initializeDummyData()
  │     ├─ _stories = [Story, Story, ..., Story]  // 10 items
  │     └─ _posts = [Post, Post, ..., Post]       // 5 items
  │
  └─ build()
     ├─ StoriesBar._stories
     └─ FeedPost._posts
```

### After Like
```
Before:
_posts[0] = Post(likes: 245, ...)

User taps Like →
ExploreScreen._handleLike(_posts[0])

After:
_posts[0] = Post(likes: 246, ...)

setState() → rebuild FeedPost
```

### After Comment
```
Before:
_posts[0].comments = ['🔥 Looks beautiful!', 'This is so relaxing 😍']

User taps Comment →
Bottom sheet shows →
User types & sends →
ExploreScreen._handleComment(_posts[0])

After:
_posts[0].comments = ['...', '...', 'New comment text']

setState() → rebuild FeedPost
```

### After View Story
```
Before:
_stories[0].isViewed = false  // gradient border

User taps Story →
ExploreScreen._handleStoryTap(_stories[0])

After:
_stories[0].isViewed = true   // gray border

setState() → rebuild StoriesBar
```

---

## 🎨 Styling & Theme Integration

```
Colors Used:
├─ Background: Theme.of(context).scaffoldBackgroundColor
├─ Card: Colors.grey.shade900
├─ Text Primary: Colors.white
├─ Text Secondary: Colors.white70
├─ Border/Divider: Colors.white12
├─ Accent Gradient: LinearGradient(
│                     [Colors.purple.shade400, Colors.pink.shade400]
│                   )
├─ Like Icon: Colors.red.shade400
└─ Comment Icon: Colors.blue.shade400
```

---

## 📦 Module Imports

```
explore_screen.dart
├─ import 'package:flutter/material.dart'
├─ import 'package:w3dating_app/template/bottom_navigation.dart'
├─ import 'post_model.dart'
├─ import 'stories_bar.dart'
└─ import 'feed_post.dart'

stories_bar.dart
├─ import 'package:flutter/material.dart'
└─ import 'post_model.dart'

feed_post.dart
├─ import 'package:flutter/material.dart'
└─ import 'post_model.dart'

post_model.dart
└─ (No imports needed)
```

---

## 🔌 API Placeholders for Future Integration

Current dummy data locations:

### Stories Data (lines ~28-93)
```dart
_stories = [
  Story(
    id: '1',
    userName: 'Sarah',
    userAvatar: 'https://...', ← Replace with API URL
    images: ['https://...'],    ← Replace with API URL
    timestamp: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  // ... more stories
];
```

### Posts Data (lines ~94-220)
```dart
_posts = [
  Post(
    id: '1',
    userName: 'Sarah Johnson',
    userAvatar: 'https://...', ← Replace with API URL
    image: 'https://...',       ← Replace with API URL
    caption: 'Amazing sunset...', ← From API
    likes: 245,                 ← From API
    comments: [...],            ← From API
    timestamp: DateTime.now()..., ← From API
  ),
  // ... more posts
];
```

**Future Integration Points:**
- Replace hardcoded data with API calls
- Use pagination for infinite scroll
- WebSocket for real-time updates
- Database caching for offline support

---

## 🧪 Testing Scenarios

### Test Case 1: Like Functionality
```
1. Load app → Explore tab
2. Note likes count on post #1 (245)
3. Tap Like button
4. Verify likes count increases to 246 ✓
5. Tap Like again → 247 ✓
```

### Test Case 2: Comment Functionality
```
1. Load app → Explore tab
2. Tap Comment button on post #1
3. Verify bottom sheet opens ✓
4. See existing comments displayed ✓
5. Type new comment "Great post!"
6. Tap send button
7. Bottom sheet closes ✓
8. New comment appears in preview ✓
9. Comments counter increases ✓
```

### Test Case 3: Story View Tracking
```
1. Load app → Explore tab
2. Observe Story #1 has gradient border (unviewed)
3. Tap Story #1 avatar
4. Verify border changes to gray ✓
5. Verify SnackBar shows "Sarah's story opened" ✓
6. Observe Story #2 already gray (pre-viewed) ✓
```

### Test Case 4: Responsive Layout
```
1. Scroll StoriesBar left/right ✓
2. Scroll Feed up/down ✓
3. Verify bottom nav still accessible ✓
4. Test on different screen sizes ✓
5. Verify images load properly ✓
```

---

## 🚀 Performance Considerations

### Current (Dummy Data)
- `ListView.builder` for feed (efficient rendering)
- Horizontal scroll for stories (lazy loading)
- ~15 images loaded from unsplash (cached by Flutter)

### Future Optimization
- Implement `LazyLoadingListView` for pagination
- Add `Image.cache()` for memory efficiency
- Implement `IsolatePool` for heavy operations
- Add `SharedPreferences` for offline caching

---

## 📋 Checklist

- [x] Post model created
- [x] Story model created
- [x] StoriesBar widget created
- [x] FeedPost widget created
- [x] ExploreScreen refactored
- [x] Like functionality working
- [x] Comment functionality working
- [x] Story view tracking working
- [x] Dark theme applied
- [x] Dummy data created (10 stories, 5 posts)
- [x] Responsive layout
- [x] Error handling for images
- [x] Documentation written

---

**Last Updated:** 28 December 2025
