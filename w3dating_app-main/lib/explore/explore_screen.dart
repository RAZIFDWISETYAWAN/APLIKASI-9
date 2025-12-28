import 'package:flutter/material.dart';
import 'package:w3dating_app/template/bottom_navigation.dart';
import 'package:w3dating_app/controllers/explore_controller.dart';
import '../services/api_service.dart';
import 'post_model.dart';
import 'stories_bar.dart';
import 'feed_post.dart';
import 'my_posts_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

	@override
	State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late List<Post> _posts;
  final String _currentUserId = 'user_current';
  final String _currentUserName = 'You';
  final String _currentUserAvatar = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150';
  bool _showViewingChip = false;
  final _exploreController = ExploreController.instance;

	@override
	void initState() {
		super.initState();
    _initializeDummyData();
    _exploreController.addListener(_onExploreUpdate);
    _exploreController.refresh(); // Load explore users
	}

  @override
  void dispose() {
    _exploreController.removeListener(_onExploreUpdate);
    super.dispose();
  }

  void _onExploreUpdate() {
    if (mounted) setState(() {});
  }

  void _initializeDummyData() {
    _posts = [];
    _fetchPosts();
  }

  Future<void> _fetchPosts({int page = 1}) async {
    try {
      final api = ApiService();
      final res = await api.getPosts(page: page);
      if (res['success'] == true) {
        final data = res['data'];
        final List items = (data is Map && data['data'] is List) ? data['data'] : (res['data'] as List);
        setState(() {
          _posts = items.map((item) {
            final ts = item['created_at']?.toString();
            return Post(
              id: item['id'].toString(),
              userId: (item['user_id'] ?? '').toString(),
              userName: (item['user_name'] ?? 'User').toString(),
              userAvatar: (item['user_avatar'] ?? _currentUserAvatar).toString(),
              image: (item['image'] ?? '').toString(),
              caption: (item['caption'] ?? '').toString(),
              likes: int.tryParse((item['likes'] ?? 0).toString()) ?? 0,
              comments: const [],
              timestamp: ts != null ? DateTime.tryParse(ts) ?? DateTime.now() : DateTime.now(),
            );
          }).toList();
        });
      }
    } catch (_) {}
  }

  void _handleLike(Post post) {
    ApiService().likePost(int.tryParse(post.id) ?? 0);
    setState(() {
      post.likes += 1;
    });
  }

  void _handleDelete(Post post) {
    setState(() {
      _posts.removeWhere((p) => p.id == post.id);
    });
  }

  void _handleAddComment(Post post, String text) {
    setState(() {
      post.comments.add(text);
    });
  }

  void _handleEditCaption(Post post, String text) {
    setState(() {
      post.caption = text;
    });
  }

  void _createPost(String caption, String imageUrl) {
    ApiService().createPost(caption: caption, image: imageUrl).then((res) {
      if (res['success'] == true) {
        _fetchPosts();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post created')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to create post')));
      }
    });
  }

  void _openCreatePostSheet() {
    final captionController = TextEditingController();
    final imageController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.grey.shade900,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: captionController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Write a caption...',
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.grey.shade800,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: imageController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 1,
                    decoration: InputDecoration(
                      hintText: 'Image URL (optional)',
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.grey.shade800,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            final caption = captionController.text.trim();
                            final imageUrl = imageController.text.trim();
                            if (caption.isNotEmpty) {
                              Navigator.pop(context);
                              _createPost(caption, imageUrl);
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post created')));
                            }
                          },
                          child: const Text('Post'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

	// Removed legacy story handlers and option sheets in favor of simplified spec
	@override
	Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
        ),
        centerTitle: true,
        title: const Text('Explore', style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [
          IconButton(
            tooltip: 'My Posts',
            icon: const Icon(Icons.folder_shared_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MyPostsScreen(
                    allPosts: _posts,
                    currentUserId: _currentUserId,
                    onEditCaption: (post, text) => _handleEditCaption(post, text),
                    onDelete: (post) => _handleDelete(post),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            StoriesBar(exploreController: _exploreController),
            const Divider(height: 1, color: Colors.white12),
            const SizedBox(height: 6),
            Visibility(
              visible: _showViewingChip,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Chip(
                    backgroundColor: Colors.grey.shade800,
                    label: Text(
                      'Viewing as @$_currentUserName',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.metrics.pixels > 12 && !_showViewingChip) {
                    setState(() => _showViewingChip = true);
                  } else if (notification.metrics.pixels <= 12 && _showViewingChip) {
                    setState(() => _showViewingChip = false);
                  }
                  return false;
                },
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                  itemCount: _posts.length,
                  itemBuilder: (context, index) {
                    final post = _posts[index];
                    return FeedPost(
                      post: post,
                      onLike: () => _handleLike(post),
                      onDelete: () {
                        final id = int.tryParse(post.id);
                        if (id != null) {
                          ApiService().deletePost(id).then((res) {
                            if (res['success'] == true) {
                              _handleDelete(post);
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post deleted')));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to delete post')));
                            }
                          });
                        }
                      },
                      currentUserId: _currentUserId,
                      onAddComment: (text) => _handleAddComment(post, text),
                      onEditCaption: (text) {
                        final id = int.tryParse(post.id);
                        if (id != null) {
                          ApiService().updatePost(id, caption: text, image: post.image).then((res) {
                            if (res['success'] == true) {
                              _handleEditCaption(post, text);
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Caption updated')));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to update caption')));
                            }
                          });
                        }
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openCreatePostSheet,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: AppBottomNavigation(currentIndex: 1),
    );
  }
}