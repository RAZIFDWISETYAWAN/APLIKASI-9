# 💻 Social Feed - Code Snippets & Reference

Dokumentasi cepat dengan code snippets untuk quick reference.

---

## 📋 Table of Contents

1. [Model Classes](#model-classes)
2. [StoriesBar Widget](#storiesbar-widget)
3. [FeedPost Widget](#feedpost-widget)
4. [ExploreScreen Logic](#explorescreen-logic)
5. [Styling & Theme](#styling--theme)
6. [Future Extensions](#future-extensions)

---

## Model Classes

### Post Model
```dart
class Post {
  final String id;
  final String userName;
  final String userAvatar;
  final String? image;
  final String caption;
  int likes;
  List<String> comments;
  final DateTime timestamp;

  Post({
    required this.id,
    required this.userName,
    required this.userAvatar,
    this.image,
    required this.caption,
    this.likes = 0,
    this.comments = const [],
    required this.timestamp,
  });

  // Create copy with optional replacements
  Post copyWith({
    String? id,
    String? userName,
    String? userAvatar,
    String? image,
    String? caption,
    int? likes,
    List<String>? comments,
    DateTime? timestamp,
  }) {
    return Post(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      image: image ?? this.image,
      caption: caption ?? this.caption,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
```

### Story Model
```dart
class Story {
  final String id;
  final String userName;
  final String userAvatar;
  final List<String> images;
  final DateTime timestamp;
  bool isViewed;

  Story({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.images,
    required this.timestamp,
    this.isViewed = false,
  });
}
```

---

## StoriesBar Widget

### Basic Structure
```dart
import 'package:flutter/material.dart';
import 'post_model.dart';

class StoriesBar extends StatelessWidget {
  final List<Story> stories;
  final Function(Story) onStoryTap;

  const StoriesBar({
    Key? key,
    required this.stories,
    required this.onStoryTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: _buildStoryItem(context, story),
          );
        },
      ),
    );
  }

  Widget _buildStoryItem(BuildContext context, Story story) {
    return GestureDetector(
      onTap: () => onStoryTap(story),
      child: Column(
        children: [
          // Gradient/Gray border for avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: story.isViewed
                  ? null
                  : LinearGradient(
                      colors: [
                        Colors.purple.shade400,
                        Colors.pink.shade400,
                      ],
                    ),
            ),
            padding: const EdgeInsets.all(2),
            child: _buildAvatarContent(context, story),
          ),
          const SizedBox(height: 8),
          // Username
          SizedBox(
            width: 80,
            child: Text(
              story.userName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarContent(BuildContext context, Story story) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      padding: const EdgeInsets.all(3),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: story.isViewed
              ? Border.all(color: Colors.grey.shade700, width: 2)
              : null,
        ),
        child: ClipOval(
          child: Image.network(
            story.userAvatar,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade800,
                child: const Icon(Icons.person, color: Colors.white54),
              );
            },
          ),
        ),
      ),
    );
  }
}
```

---

## FeedPost Widget

### Post Card Structure
```dart
import 'package:flutter/material.dart';
import 'post_model.dart';

class FeedPost extends StatelessWidget {
  final Post post;
  final Function(Post) onLike;
  final Function(Post) onComment;

  const FeedPost({
    Key? key,
    required this.post,
    required this.onLike,
    required this.onComment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade900,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          if (post.image != null) _buildImage(),
          _buildCaption(),
          _buildStats(),
          Divider(color: Colors.white12, height: 1),
          _buildActions(context),
          if (post.comments.isNotEmpty) _buildCommentsPreview(),
        ],
      ),
    );
  }

  // Header: Avatar + Username + Time
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.purple.shade400,
                width: 1.5,
              ),
            ),
            child: ClipOval(
              child: Image.network(
                post.userAvatar,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade800,
                    child: const Icon(Icons.person, color: Colors.white54),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.userName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                Text(
                  _formatTime(post.timestamp),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Image
  Widget _buildImage() {
    return Container(
      width: double.infinity,
      color: Colors.black26,
      child: Image.network(
        post.image!,
        fit: BoxFit.cover,
        height: 300,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 300,
            color: Colors.grey.shade800,
            child: const Center(
              child: Icon(Icons.broken_image, color: Colors.white54),
            ),
          );
        },
      ),
    );
  }

  // Caption
  Widget _buildCaption() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Text(
        post.caption,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.white,
          height: 1.4,
        ),
      ),
    );
  }

  // Like & Comment counters
  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          Text(
            '${post.likes} likes',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            '${post.comments.length} comments',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Like & Comment buttons
  Widget _buildActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          // Like button
          Expanded(
            child: GestureDetector(
              onTap: () => onLike(post),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite, size: 20, color: Colors.red.shade400),
                  const SizedBox(width: 8),
                  const Text(
                    'Like',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Divider
          Container(height: 24, width: 1, color: Colors.white12),
          // Comment button
          Expanded(
            child: GestureDetector(
              onTap: () => onComment(post),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.comment, size: 20, color: Colors.blue.shade400),
                  const SizedBox(width: 8),
                  const Text(
                    'Comment',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Comments preview
  Widget _buildCommentsPreview() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: Colors.white12, height: 12),
          const SizedBox(height: 8),
          ...post.comments.take(2).map((comment) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                comment,
                style: const TextStyle(fontSize: 13, color: Colors.white70),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          if (post.comments.length > 2)
            Text(
              'View all ${post.comments.length} comments',
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue.shade400,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

  // Helper: Format timestamp
  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) return 'now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }
}
```

---

## ExploreScreen Logic

### Handle Like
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

### Handle Comment
```dart
void _handleComment(Post post) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.grey.shade900,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        color: Colors.grey.shade900,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Add Comment',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Comments list
            SizedBox(
              height: 150,
              child: post.comments.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No comments yet. Be the first!',
                        style: TextStyle(
                          color: Colors.white54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: post.comments.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            post.comments[index],
                            style: const TextStyle(color: Colors.white70),
                          ),
                        );
                      },
                    ),
            ),
            // Input field
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Write a comment...',
                        hintStyle: TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: Colors.grey.shade800,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      if (_commentController.text.isNotEmpty) {
                        setState(() {
                          final index =
                              _posts.indexWhere((p) => p.id == post.id);
                          if (index != -1) {
                            final newComments =
                                List<String>.from(_posts[index].comments);
                            newComments.add(_commentController.text);
                            _posts[index] =
                                _posts[index].copyWith(comments: newComments);
                          }
                        });
                        _commentController.clear();
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Colors.purple.shade400,
                            Colors.pink.shade400,
                          ],
                        ),
                      ),
                      child: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
```

### Handle Story Tap
```dart
void _handleStoryTap(Story story) {
  setState(() {
    final index = _stories.indexWhere((s) => s.id == story.id);
    if (index != -1) {
      _stories[index].isViewed = true;
    }
  });
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('${story.userName}\'s story opened'),
      duration: const Duration(seconds: 1),
    ),
  );
}
```

---

## Styling & Theme

### Dark Theme Colors
```dart
// Background
Theme.of(context).scaffoldBackgroundColor  // Main background

// Cards & Components
Colors.grey.shade900                        // Card background
Colors.grey.shade800                        // Input field background
Colors.grey.shade700                        // Borders

// Text
Colors.white                                // Primary text
Colors.white70                              // Secondary text
Colors.white54                              // Tertiary text
Colors.white12                              // Dividers

// Accents
Colors.purple.shade400                      // Primary accent
Colors.pink.shade400                        // Secondary accent
Colors.red.shade400                         // Like color
Colors.blue.shade400                        // Comment color

// Gradients
LinearGradient(
  colors: [
    Colors.purple.shade400,
    Colors.pink.shade400,
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

### Common Styling Patterns
```dart
// Story border (unviewed)
Container(
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: LinearGradient(
      colors: [Colors.purple.shade400, Colors.pink.shade400],
    ),
  ),
)

// Story border (viewed)
Container(
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(
      color: Colors.grey.shade700,
      width: 2,
    ),
  ),
)

// Card with rounded corners
Card(
  color: Colors.grey.shade900,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
)

// Gradient button
Container(
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: LinearGradient(
      colors: [Colors.purple.shade400, Colors.pink.shade400],
    ),
  ),
)
```

---

## Future Extensions

### Add Upload Feature
```dart
// Add to ExploreScreen
Future<void> _uploadPost() async {
  // Pick image
  final pickedFile = await _imagePicker.pickImage(
    source: ImageSource.gallery,
  );

  if (pickedFile != null) {
    // Create new post
    final newPost = Post(
      id: DateTime.now().toString(),
      userName: 'Current User',
      userAvatar: 'current_user_avatar',
      image: pickedFile.path,
      caption: 'New post caption',
      timestamp: DateTime.now(),
    );

    setState(() {
      _posts.insert(0, newPost);
    });
  }
}
```

### Add Delete Feature
```dart
void _deletePost(String postId) {
  setState(() {
    _posts.removeWhere((p) => p.id == postId);
  });
}
```

### Add Edit Feature
```dart
void _editComment(int postIndex, int commentIndex, String newText) {
  setState(() {
    _posts[postIndex].comments[commentIndex] = newText;
  });
}
```

### Add Share Feature
```dart
Future<void> _sharePost(Post post) async {
  await Share.share(
    '${post.caption}\n\n${post.image}',
    subject: '${post.userName} shared a post',
  );
}
```

### Add Real-time Updates (WebSocket)
```dart
void _setupRealtimeListener() {
  _socket.on('post_updated', (data) {
    setState(() {
      final index = _posts.indexWhere((p) => p.id == data['id']);
      if (index != -1) {
        _posts[index] = Post.fromJson(data);
      }
    });
  });
}
```

### Add Pagination
```dart
void _loadMorePosts() {
  setState(() {
    _isLoading = true;
  });

  Future.delayed(const Duration(seconds: 1), () {
    setState(() {
      _posts.addAll(_generateMoreDummyPosts());
      _isLoading = false;
    });
  });
}
```

---

**End of Code Snippets**
