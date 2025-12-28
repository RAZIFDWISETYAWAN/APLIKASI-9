# 🧪 Social Feed Testing & Demo Guide

## 🎯 Quick Start

### Run the App
```bash
flutter run
```

### Navigate to Explore Page
1. Launch app
2. Complete login/auth (if needed)
3. Tap **Explore** tab in bottom navigation
4. You should see:
   - Stories bar at top (horizontal scrollable)
   - Feed below with posts (vertical scrollable)

---

## ✨ Feature Testing

### 1️⃣ Stories Display

**What You Should See:**
- 10 story avatars in horizontal scroll
- Each avatar has border (gradient or gray)
- User names below avatars
- Gradient border (purple→pink) = unviewed
- Gray border = already viewed

**Test:**
```
✓ Scroll stories left & right
✓ See all 10 stories
✓ Avatar images load from Unsplash
✓ Names are visible & centered
✓ Borders are correct color
```

---

### 2️⃣ View Story (Tap Avatar)

**Test Steps:**
1. Find a story with **GRADIENT BORDER** (unviewed)
2. Tap the avatar
3. Observe:
   - ✓ SnackBar appears: "Sarah's story opened"
   - ✓ Border changes from gradient → gray
   - ✓ Story is now marked as viewed

**Example:**
```
Before:  [😊] Sarah  ← gradient border
After:   [😊] Sarah  ← gray border
```

---

### 3️⃣ Feed Posts Display

**What You Should See:**
- 5 posts in vertical list
- Each post contains:
  - User avatar + name + timestamp
  - Optional post image
  - Caption text
  - Like & comment counters
  - Action buttons (Like, Comment)
  - Comments preview section

**Test:**
```
✓ All 5 posts visible when scrolled
✓ Images load correctly
✓ Captions display with emojis
✓ Timestamps show (e.g., "2h ago", "5h ago")
✓ Like counts visible
✓ Comment counts visible
```

---

### 4️⃣ Like Functionality

**Current State:**
```
Post #1 (Sarah Johnson):  ❤️ 245 likes
Post #2 (Emma Wilson):     ❤️ 189 likes
Post #3 (Jessica Chen):    ❤️ 156 likes
Post #4 (Rachel Lee):      ❤️ 312 likes
Post #5 (Amanda Scott):    ❤️ 98 likes
```

**Test Steps:**
1. Open Explore page
2. Locate "Sarah Johnson" post (245 likes)
3. Tap ❤️ **Like button**
4. Observe:
   - ✓ Counter increases: 245 → 246
   - ✓ Button visual feedback
   - ✓ No page reload needed

**Try Multiple Likes:**
```
Tap Like once:   246 ✓
Tap Like again:  247 ✓
Tap Like again:  248 ✓
```

---

### 5️⃣ Comment Functionality

**Test Steps:**
1. Find "Emma Wilson" post (has 3 existing comments)
2. Tap 💬 **Comment button**
3. Bottom sheet appears with:
   - ✓ "Add Comment" header
   - ✓ Existing comments visible:
     - "Where is this place? Looks cozy!"
     - "I need this energy ✨"
     - "Best time of day ☀️"
   - ✓ Text input field
   - ✓ Send button (gradient circle)

**Add New Comment:**
1. Type in input: `"Love this! 💕"`
2. Tap send button (gradient circle)
3. Observe:
   - ✓ Bottom sheet closes
   - ✓ New comment appears in preview
   - ✓ Comment counter increases: 3 → 4
   - ✓ Comment saved to list

**Try Another Post:**
1. Find "Sarah Johnson" post (has 2 comments)
2. Tap Comment
3. Type: `"Amazing moment!"`
4. Send
5. Verify:
   - ✓ Comment counter: 2 → 3
   - ✓ Preview shows first 2 comments

---

### 6️⃣ Comments Preview

**What to Observe:**
```
Post #1 (Sarah):
├─ Comment 1: "🔥 Looks beautiful! Count me in!"
├─ Comment 2: "This is so relaxing 😍"
└─ (No "View all" link - only 2 comments)

Post #2 (Emma):
├─ Comment 1: "Where is this place? Looks cozy!"
├─ Comment 2: "I need this energy ✨"
└─ "View all 3 comments" link (3rd hidden)

Post #4 (Rachel):
├─ Comment 1: "Where is this??​"
├─ Comment 2: "Looks like paradise! 😍"
└─ "View all 3 comments" link
```

---

## 🎨 UI/UX Verification

### Color Scheme
```
✓ Background: Dark gray (consistent)
✓ Text: White & white70
✓ Cards: Dark gray (lighter than background)
✓ Dividers: Subtle white12
✓ Like button: Red icon
✓ Comment button: Blue icon
✓ Gradient: Purple→Pink
```

### Layout Check
```
✓ Stories bar height: ~110px
✓ Post cards: Full width with padding
✓ Avatar sizes: 48px (posts), 80px (stories)
✓ Spacing consistent throughout
✓ Bottom nav visible above posts
✓ Text readable on dark background
```

### Image Loading
```
✓ Story avatars load
✓ Post images load
✓ User avatars load
✓ Fallback UI if image fails
✓ No white flashes (smooth loading)
```

---

## 📊 Dummy Data Reference

### Stories (10 Total)

| # | Name | Avatar | Viewed | Timestamp |
|---|------|--------|--------|-----------|
| 1 | Sarah | unsplash 1 | ❌ | 2h ago |
| 2 | Emma | unsplash 2 | ✓ | 4h ago |
| 3 | Jessica | unsplash 3 | ❌ | 1h ago |
| 4 | Rachel | unsplash 4 | ✓ | 6h ago |
| 5 | Amanda | unsplash 5 | ❌ | 3h ago |
| 6 | Sofia | unsplash 6 | ❌ | 5h ago |
| 7 | Maria | unsplash 7 | ✓ | 7h ago |
| 8 | Lisa | unsplash 8 | ❌ | 2h ago |
| 9 | Nina | unsplash 9 | ❌ | 8h ago |
| 10 | Chloe | unsplash 10 | ✓ | 9h ago |

### Posts (5 Total)

| # | User | Likes | Comments | Has Image |
|---|------|-------|----------|-----------|
| 1 | Sarah Johnson | 245 | 2 | ✓ Beach |
| 2 | Emma Wilson | 189 | 3 | ✓ Coffee |
| 3 | Jessica Chen | 156 | 1 | ✓ Workout |
| 4 | Rachel Lee | 312 | 3 | ✓ Travel |
| 5 | Amanda Scott | 98 | 1 | ✓ Books |

---

## 🐛 Troubleshooting

### Issue: Images not loading
**Solution:**
- Check internet connection
- Wait a few seconds (Unsplash might be slow)
- Check Unsplash URLs in code are correct

### Issue: App crashes on like
**Solution:**
- Verify _posts list is initialized
- Check _handleLike() method is correct
- Check post.copyWith() works

### Issue: Comment bottom sheet not appearing
**Solution:**
- Check _handleComment() is wired correctly
- Verify showModalBottomSheet is proper
- Check _commentController is initialized

### Issue: Stories not scrollable
**Solution:**
- Check StoriesBar has SizedBox(height: 110)
- Verify ListView.builder has scrollDirection: horizontal
- Check padding/margins aren't blocking scroll

### Issue: UI doesn't match dark theme
**Solution:**
- Verify using Theme.of(context).scaffoldBackgroundColor
- Check Colors.grey.shade900 for cards
- Verify text is Colors.white, not Colors.black

---

## 📱 Device Testing

### Screen Sizes Tested
```
✓ Android small (320px)
✓ Android medium (375px)
✓ Android large (412px)
✓ Tablet (768px+)
```

### Orientation
```
✓ Portrait mode
✓ Landscape mode (if supported)
```

---

## 🎬 Demo Scenario

**Complete test flow (2-3 minutes):**

```
1. Open app → Explore tab
2. Observe stories bar (10 items visible)
3. Scroll stories left & right
4. Find unviewed story (gradient border)
5. Tap avatar → SnackBar appears ✓
6. See story border changed to gray ✓
7. Scroll down to feed
8. See 5 posts with images
9. Tap Like on post #1 → counter +1 ✓
10. Tap Like on post #2 → counter +1 ✓
11. Tap Comment on post #2 → bottom sheet ✓
12. Type comment → send button ✓
13. Comment added → bottom sheet closes ✓
14. Counter increases ✓
15. New comment visible in preview ✓
16. Test other posts ✓
```

---

## ✅ Sign-Off Checklist

After testing, verify:

- [ ] Stories display horizontally
- [ ] Stories have correct borders (gradient/gray)
- [ ] Can scroll stories left/right
- [ ] Tapping story marks as viewed
- [ ] SnackBar appears on story tap
- [ ] Feed posts display vertically
- [ ] Post images load
- [ ] Like button works (counter increases)
- [ ] Comment button opens bottom sheet
- [ ] Can add comment
- [ ] New comment saved & visible
- [ ] Comment counter increases
- [ ] Dark theme consistent
- [ ] No app crashes
- [ ] No console errors

---

## 📝 Notes for Developers

### When Ready for Backend Integration:

1. Replace dummy data with API calls
```dart
// Current:
_stories = [Story(...), Story(...), ...];

// Future:
_stories = await apiService.fetchStories();
```

2. Replace setState() with proper state management
```dart
// Current:
setState(() { _posts[index].likes++ });

// Future:
context.read<PostProvider>().likePost(post.id);
```

3. Add real-time updates
```dart
// Use WebSocket or Stream
postsStream.listen((updatedPosts) {
  setState(() { _posts = updatedPosts; });
});
```

4. Add pagination
```dart
// For infinite scroll
if (_isNearEnd) {
  _fetchMorePosts();
}
```

---

**Happy Testing! 🎉**

For issues or questions, check SOCIAL_FEED_README.md and SOCIAL_FEED_ARCHITECTURE.md
