🧪 QUICK TEST GUIDE - Verify All Features Work

════════════════════════════════════════════════════════════════════════════

✅ PRE-TEST CHECKLIST

Before testing, verify files exist:
  ☑ lib/explore/post_model.dart
  ☑ lib/explore/stories_bar.dart
  ☑ lib/explore/feed_post.dart
  ☑ lib/explore/explore_screen.dart

All files should be in lib/explore/ folder.


════════════════════════════════════════════════════════════════════════════

🚀 STEP 1: RUN THE APP

Command:
  flutter run

Expected:
  - App starts successfully
  - No compilation errors
  - No runtime exceptions


════════════════════════════════════════════════════════════════════════════

📍 STEP 2: NAVIGATE TO EXPLORE PAGE

Action:
  1. Wait for app to load
  2. Look at bottom navigation bar
  3. Tap "Explore" tab (should be middle or right)

Expected:
  - Page loads without errors
  - See "Explore" as page title (if AppBar exists)
  - See two sections:
    a) Stories at top (10 circular avatars in horizontal scroll)
    b) Feed below (cards with posts)


════════════════════════════════════════════════════════════════════════════

👀 STEP 3: VERIFY STORIES BAR

What to look for:
  ✓ 10 story avatars displayed
  ✓ Circular shape (80x80)
  ✓ User names below each avatar
  ✓ Some avatars have GRADIENT BORDER (purple→pink) - these are UNVIEWED
  ✓ Some avatars have GRAY BORDER - these are VIEWED
  ✓ Avatars are scrollable horizontally

Action:
  - Swipe stories left with your finger
  - Swipe right
  - Verify you can see all 10 stories

Expected:
  ✅ Smooth horizontal scrolling
  ✅ All 10 stories visible
  ✅ Images load from Unsplash
  ✅ Names are readable


════════════════════════════════════════════════════════════════════════════

🎯 STEP 4: TEST STORY TAP (View Story)

Find a story with GRADIENT BORDER (unviewed):
  - Look for Sarah, Jessica, Amanda, Sofia, Lisa, or Nina
  - These will have purple/pink gradient border

Action:
  1. Tap on any unviewed story avatar
  2. Observe what happens

Expected:
  ✅ SnackBar appears at bottom: "Sarah's story opened"
  ✅ Story border changes from gradient to GRAY
  ✅ Story is now marked as VIEWED
  ✅ No crash or error

If successful:
  ✓ Story view tracking works!


════════════════════════════════════════════════════════════════════════════

📰 STEP 5: VIEW FEED POSTS

Scroll down from stories:
  1. Scroll down on the page
  2. Stories bar should stay at top (or scroll away)
  3. Feed posts should become visible

Expected to see:
  ✅ 5 post cards stacked vertically
  ✅ Each post has:
     - User avatar (small circle with border)
     - User name (e.g., "Sarah Johnson")
     - Time ago (e.g., "2h ago")
     - Post image (beautiful photo)
     - Caption text (with emojis)
     - Like counter (e.g., "245 likes")
     - Comment counter (e.g., "2 comments")
     - ❤️ Like button
     - 💬 Comment button
     - Comments preview below buttons

Visual check:
  ✓ Images load properly
  ✓ Text is readable (white on dark)
  ✓ Buttons are visible
  ✓ Proper spacing between posts


════════════════════════════════════════════════════════════════════════════

❤️ STEP 6: TEST LIKE FEATURE

Find first post (Sarah Johnson - Beach):
  - Should show "245 likes"

Action:
  1. Tap ❤️ Like button under the post
  2. Watch the counter

Expected:
  ✅ Counter changes from 245 → 246
  ✅ Happens immediately (no lag)
  ✅ UI updates smoothly

Test again:
  3. Tap Like button again
  4. Counter should go 246 → 247

Verification:
  ✓ Like works multiple times
  ✓ Counter increments each time
  ✓ Real-time feedback


════════════════════════════════════════════════════════════════════════════

💬 STEP 7: TEST COMMENT FEATURE

Find second post (Emma Wilson - Coffee):
  - Should show "3 comments"

Action:
  1. Tap 💬 Comment button under the post
  2. Wait for modal to appear

Expected:
  ✅ Bottom sheet modal opens
  ✅ Shows title "Add Comment"
  ✅ Shows existing comments:
     - "Where is this place? Looks cozy!"
     - "I need this energy ✨"
     - "Best time of day ☀️"
  ✅ Text input field at bottom
  ✅ Send button (gradient circle) on right

Action (Continue):
  3. Tap in the text field
  4. Type: "Great post!"
  5. Tap send button (gradient purple/pink circle)

Expected:
  ✅ Text you typed appears in input
  ✅ Modal closes smoothly
  ✅ Comment counter increases: 3 → 4
  ✅ New comment "Great post!" appears in preview

Verification:
  ✓ Comment modal works
  ✓ Input field works
  ✓ Send button works
  ✓ Comment saves
  ✓ Counter updates
  ✓ Comments display


════════════════════════════════════════════════════════════════════════════

📊 STEP 8: VERIFY DATA PERSISTS

Action:
  1. Scroll up to see stories again
  2. Like another post (try post #3)
  3. Add another comment (try post #4)
  4. Scroll around
  5. Go back to posts you modified

Expected:
  ✅ Like counter still shows updated number
  ✅ Comment counter shows updated number
  ✅ Story border remains gray (viewed)
  ✅ New comments stay in preview

Verification:
  ✓ State management works
  ✓ Data persists during session
  ✓ No data loss


════════════════════════════════════════════════════════════════════════════

🎨 STEP 9: VERIFY UI/UX

Check visual consistency:
  ✓ Dark theme applied throughout
  ✓ Background is dark gray
  ✓ Text is white (readable)
  ✓ Cards have darker background
  ✓ Buttons have proper colors
  ✓ Like button shows red heart
  ✓ Comment button shows blue chat
  ✓ Proper spacing between elements
  ✓ No overlapping UI elements
  ✓ Images load properly
  ✓ Bottom navigation visible

Check responsiveness:
  ✓ Content fits screen properly
  ✓ No horizontal scrolling needed (except stories)
  ✓ Text wraps properly
  ✓ Images scale correctly
  ✓ Buttons are tappable (good size)


════════════════════════════════════════════════════════════════════════════

⚡ STEP 10: PERFORMANCE CHECK

Observe behavior:
  ✓ Stories scroll smoothly (no jank)
  ✓ Feed scrolls smoothly
  ✓ Images load quickly
  ✓ Like/comment respond instantly
  ✓ No app freezing
  ✓ No excessive app memory use
  ✓ No battery drain issues


════════════════════════════════════════════════════════════════════════════

🐛 TROUBLESHOOTING

If images don't load:
  → Check internet connection
  → Unsplash URLs might be slow
  → Check if device can access external images
  → App will show fallback icon if image fails

If like button doesn't work:
  → Verify explore_screen.dart has _handleLike method
  → Check FeedPost widget receives onLike callback
  → Check setState() is being called

If comment modal doesn't open:
  → Verify showModalBottomSheet is implemented
  → Check _handleComment method exists
  → Check TextEditingController is initialized

If app crashes:
  → Check console for error messages
  → Verify all imports are correct
  → Check post_model.dart has all required fields
  → Verify no null pointer exceptions

If stories don't show:
  → Check StoriesBar is added to Column in explore_screen.dart
  → Verify _stories list is initialized in _initializeDummyData
  → Check story images URLs are valid


════════════════════════════════════════════════════════════════════════════

✅ FINAL VERIFICATION CHECKLIST

After testing, verify all work:

Stories:
  ☑ All 10 stories display
  ☑ Horizontal scroll works
  ☑ Border colors correct (gradient/gray)
  ☑ Names visible
  ☑ Tap works
  ☑ View tracking works

Feed:
  ☑ All 5 posts display
  ☑ Vertical scroll works
  ☑ Images load
  ☑ Text readable
  ☑ Counters show

Like:
  ☑ Like button responds
  ☑ Counter increments
  ☑ Works multiple times
  ☑ Instant feedback

Comment:
  ☑ Comment button opens modal
  ☑ Existing comments show
  ☑ Input field works
  ☑ Send button works
  ☑ New comment saves
  ☑ Counter increments
  ☑ Comments display

UI/UX:
  ☑ Dark theme applied
  ☑ All text readable
  ☑ Proper spacing
  ☑ No visual bugs
  ☑ Responsive layout

Performance:
  ☑ Smooth scrolling
  ☑ Quick response
  ☑ No crashes
  ☑ Images load fast


════════════════════════════════════════════════════════════════════════════

🎉 TEST COMPLETE!

If all checkmarks are done:
  ✅ YOUR SOCIAL FEED FEATURE IS FULLY FUNCTIONAL!

Status:
  🟢 Ready for use
  🟢 Ready for demo
  🟢 Ready for testing
  🟢 Ready for deployment (after backend integration)

Next steps:
  1. Share with team/stakeholders
  2. Get feedback
  3. Plan backend integration
  4. Deploy when ready


════════════════════════════════════════════════════════════════════════════

Need help? Check files:
  - FEATURE_STATUS.md (status & details)
  - SOCIAL_FEED_README.md (documentation)
  - Code comments in each .dart file

Happy testing! 🚀

════════════════════════════════════════════════════════════════════════════
