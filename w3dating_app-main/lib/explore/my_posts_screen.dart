import 'package:flutter/material.dart';
import 'post_model.dart';

class MyPostsScreen extends StatefulWidget {
  final List<Post> allPosts;
  final String currentUserId;
  final void Function(Post, String) onEditCaption;
  final void Function(Post) onDelete;

  const MyPostsScreen({
    super.key,
    required this.allPosts,
    required this.currentUserId,
    required this.onEditCaption,
    required this.onDelete,
  });

  @override
  State<MyPostsScreen> createState() => _MyPostsScreenState();
}

class _MyPostsScreenState extends State<MyPostsScreen> {
  late List<Post> _myPosts;

  @override
  void initState() {
    super.initState();
    _refreshMyPosts();
  }

  void _refreshMyPosts() {
    _myPosts = widget.allPosts.where((p) => p.userId == widget.currentUserId).toList();
  }

  Future<void> _editCaption(Post post) async {
    final controller = TextEditingController(text: post.caption);
    final updated = await showDialog<String?>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Edit Caption', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Update your caption...',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, null), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('Save')),
        ],
      ),
    );
    if (updated != null && updated.isNotEmpty) {
      widget.onEditCaption(post, updated);
      setState(() {
        _refreshMyPosts();
      });
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Caption updated')));
    }
  }

  Future<void> _deletePost(Post post) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Delete Post', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to delete this post?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Yes', style: TextStyle(color: Colors.redAccent))),
        ],
      ),
    );
    if (confirm == true) {
      widget.onDelete(post);
      setState(() {
        _refreshMyPosts();
      });
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post deleted')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Posts'),
      ),
      body: _myPosts.isEmpty
          ? const Center(
              child: Text('No posts yet', style: TextStyle(color: Colors.white70)),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _myPosts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final post = _myPosts[index];
                return Card(
                  color: Colors.grey.shade900,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        post.image,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => Container(
                          width: 64,
                          height: 64,
                          color: Colors.grey.shade800,
                          child: const Icon(Icons.image, color: Colors.white54),
                        ),
                      ),
                    ),
                    title: Text(
                      post.caption,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          Icon(Icons.favorite, size: 16, color: Colors.red.shade400),
                          const SizedBox(width: 4),
                          Text('${post.likes}', style: const TextStyle(color: Colors.white70)),
                          const SizedBox(width: 12),
                          const Icon(Icons.comment, size: 16, color: Colors.white70),
                          const SizedBox(width: 4),
                          Text('${post.comments.length}', style: const TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                    trailing: PopupMenuButton<String>(
                      color: Colors.grey.shade900,
                      onSelected: (value) {
                        if (value == 'edit') {
                          _editCaption(post);
                        } else if (value == 'delete') {
                          _deletePost(post);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(value: 'edit', child: Text('Edit')),
                        const PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                      icon: const Icon(Icons.more_vert, color: Colors.white70),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
