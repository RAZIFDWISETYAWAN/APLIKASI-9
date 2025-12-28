# 🎯 QUICK REFERENCE - Social Feed Feature

## 📂 File Locations

```
lib/explore/
├── post_model.dart           ← Data models (Post, Story)
├── stories_bar.dart          ← Stories widget (horizontal scroll)
├── feed_post.dart            ← Post card widget
└── explore_screen.dart       ← Main screen (UPDATED)

Root Documentation/
├── README_SOCIAL_FEED.md          ← Complete summary
├── SOCIAL_FEED_IMPLEMENTATION.md  ← Quick overview
├── SOCIAL_FEED_README.md          ← Full feature docs
├── SOCIAL_FEED_ARCHITECTURE.md    ← Tech architecture
├── SOCIAL_FEED_TESTING_GUIDE.md   ← Testing procedures
└── SOCIAL_FEED_CODE_SNIPPETS.md   ← Code reference
```

---

## 🚀 How to Start

### Step 1: Navigate to Feature
1. Open `lib/explore/explore_screen.dart`
2. Run the app
3. Tap **Explore** in bottom nav

### Step 2: See Features Live
- ✅ Stories bar (top) - horizontal scroll
- ✅ Feed posts (bottom) - vertical scroll
- ✅ Like & Comment buttons
- ✅ Story view tracking

### Step 3: Test Features
```
Try:
1. Scroll stories left/right
2. Tap story avatar
3. Like a post
4. Add comment
5. View your comment
```

---

## 🎨 What It Looks Like

```
┌─────────────────────────┐
│ ◄─ Explore  Settings ►  │  AppBar
├─────────────────────────┤
│ [👤] [👤] [👤] [👤]    │  Stories Bar
│Sarah Emma  Jess Rachel  │  (Horizontal)
├─────────────────────────┤
│ 👤 Sarah Johnson  2h    │  Post #1
│                         │
│  [Beautiful beach img]  │
│                         │
│ Amazing sunset view..   │
│                         │
│ ❤️ 245 likes  💬 2 c   │
│ ─────────────────────── │
│ ❤️ Like    💬 Comment  │
├─────────────────────────┤
│ 👤 Emma Wilson    5h    │  Post #2
│                         │
│  [Coffee shop img]      │
│                         │
│ Coffee date vibes ☕   │
│ ...                     │
└─────────────────────────┘

[Explore] [Match] [Chat]   Bottom Nav
```

---

## 💻 Key Components

### Post Model
```dart
Post(
  id: '1',
  userName: 'Sarah Johnson',
  userAvatar: 'https://...',
  image: 'https://...',
  caption: 'Amazing sunset!',
  likes: 245,
  comments: ['Great!', 'Love it'],
  timestamp: DateTime.now(),
)
```

### Story Model
```dart
Story(
  id: '1',
  userName: 'Sarah',
  userAvatar: 'https://...',
  images: ['https://...'],
  timestamp: DateTime.now(),
  isViewed: false,
)
```

---

## ⚡ Main Methods

### Like a Post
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
🎯 **Result:** Like counter increases by 1

### Add Comment
```dart
void _handleComment(Post post) {
  showModalBottomSheet(...);
  // User types comment
  // Tap send
  // Comment added to list
  // Counter updates
}
```
🎯 **Result:** New comment appears in feed

### View Story
```dart
void _handleStoryTap(Story story) {
  setState(() {
    final index = _stories.indexWhere((s) => s.id == story.id);
    if (index != -1) {
      _stories[index].isViewed = true;
    }
  });
  // Show SnackBar
}
```
🎯 **Result:** Story marked as viewed (border changes)

---

## 🎨 Colors & Styling

### Dark Theme Applied
```
Background     → grey.shade900 (dark gray)
Cards          → grey.shade900
Text Primary   → Colors.white
Text Secondary → Colors.white70
Borders        → Colors.white12

Accents:
├─ Like button  → Colors.red.shade400 (❤️)
├─ Comment btn  → Colors.blue.shade400 (💬)
└─ Gradient     → purple.shade400 → pink.shade400
```

### Key Styling
```dart
// Story unviewed (gradient border)
gradient: LinearGradient([purple, pink])

// Story viewed (gray border)
border: Border.all(color: Colors.grey.shade700)

// Send button (gradient circle)
Container(
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: LinearGradient([purple, pink]),
  ),
)
```

---

## 📊 Dummy Data Summary

### 10 Stories
```
Unviewed (gradient border):
  Sarah, Jessica, Amanda, Sofia, Lisa, Nina

Viewed (gray border):
  Emma, Rachel, Maria, Chloe
```

### 5 Posts
```
1. Sarah Johnson  - Beach sunset      (245 likes, 2 comments)
2. Emma Wilson    - Coffee date       (189 likes, 3 comments)
3. Jessica Chen   - Workout fitness   (156 likes, 1 comment)
4. Rachel Lee     - Travel adventure  (312 likes, 3 comments)
5. Amanda Scott   - Book club reading (98 likes, 1 comment)
```

---

## 🧪 Quick Test Checklist

- [ ] Stories display (10 items)
- [ ] Can scroll stories
- [ ] Story tap works
- [ ] Feed displays (5 items)
- [ ] Post images load
- [ ] Like button works
- [ ] Comment button works
- [ ] Dark theme looks good
- [ ] No crashes

---

## 📖 Documentation Guide

| File | Read When | Time |
|------|-----------|------|
| README_SOCIAL_FEED.md | Want complete overview | 5 min |
| SOCIAL_FEED_README.md | Need full documentation | 15 min |
| SOCIAL_FEED_TESTING_GUIDE.md | Ready to test | 10 min |
| SOCIAL_FEED_ARCHITECTURE.md | Need technical details | 20 min |
| SOCIAL_FEED_CODE_SNIPPETS.md | Want code reference | As needed |

---

## 🔧 How to Modify

### Change Colors
Edit in `feed_post.dart` & `stories_bar.dart`:
```dart
Colors.purple.shade400     // Change primary
Colors.pink.shade400       // Change secondary
Colors.red.shade400        // Change like color
```

### Change Data
Edit in `explore_screen.dart` → `_initializeDummyData()`:
```dart
_stories = [
  Story(
    userName: 'Your Name',
    userAvatar: 'your_image_url',
    // ...
  ),
];

_posts = [
  Post(
    caption: 'Your caption',
    // ...
  ),
];
```

### Change Layout
Edit in `explore_screen.dart` → `build()`:
```dart
Column(
  children: [
    StoriesBar(...),        // Stories at top
    Expanded(FeedPost(...)), // Feed below
  ],
)
```

---

## ⚠️ Common Issues

### Images Not Loading
- Check internet connection
- Verify Unsplash URLs
- Check errorBuilder fallback

### Like Button Not Working
- Verify _handleLike() is called
- Check post ID matching
- Check setState() is triggered

### Comment Not Saving
- Check TextEditingController
- Verify comment added to list
- Check comment counter updates

### Dark Theme Looks Wrong
- Check Colors.white for text
- Check Colors.grey.shade900 for cards
- Verify Theme.of() is used

---

## 🚀 Production Checklist

- [ ] Test all features thoroughly
- [ ] Get design approval
- [ ] Connect to real backend
- [ ] Add user authentication
- [ ] Add image upload
- [ ] Add delete/edit
- [ ] Add real-time updates
- [ ] Performance test
- [ ] Device test (iOS/Android)
- [ ] Deploy to production

---

## 📞 Quick Help

### How to Like?
Tap ❤️ button on post → counter increases

### How to Comment?
Tap 💬 button → type message → send → appears in feed

### How to View Story?
Tap avatar in stories bar → marked as viewed

### How to Scroll?
Stories bar: Left/Right (horizontal)
Feed: Up/Down (vertical)

---

## 🎓 For Developers

### Understanding the Flow
1. User sees Stories & Feed
2. User taps button (like/comment)
3. Handler method called (_handleLike, etc)
4. setState() updates state
5. UI rebuilds with new data
6. User sees updated post

### Key Files
- **post_model.dart**: Define Post & Story classes
- **stories_bar.dart**: UI for stories (read-only)
- **feed_post.dart**: UI for posts (like/comment buttons)
- **explore_screen.dart**: Logic & state management

### State Management
```dart
// Current: StatefulWidget with setState()
class _ExploreScreenState extends State<ExploreScreen> {
  List<Post> _posts;
  List<Story> _stories;
  
  void _handleLike(Post post) {
    setState(() { /* update */ });
  }
}
```

---

## 🎉 Summary

### What You Have
✅ Full social feed feature
✅ Stories + Posts
✅ Like & Comment
✅ Dark theme
✅ Dummy data

### Status
🟢 **Ready to Test**
🟢 **Production Code Quality**
🟢 **Fully Documented**

### Next Steps
1. Test features
2. Get approval
3. Connect backend
4. Deploy

---

**Last Updated:** 28 December 2025
**Status:** ✅ Complete
**Ready:** 🟢 Yes

Quick reference created for easy navigation! 🚀
