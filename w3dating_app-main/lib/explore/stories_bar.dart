import 'package:flutter/material.dart';
import 'package:w3dating_app/controllers/explore_controller.dart';

class StoriesBar extends StatelessWidget {
  final ExploreController exploreController;
  
  const StoriesBar({super.key, required this.exploreController});

  @override
  Widget build(BuildContext context) {
    final storyUsers = exploreController.storyUsers;

    if (storyUsers.isEmpty) {
      return const SizedBox(
        height: 110,
        child: Center(
          child: Text(
            'No stories available',
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ),
      );
    }

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: storyUsers.length,
        itemBuilder: (context, index) {
          final user = storyUsers[index];
          final displayName = user.name ?? 'User ${user.id}';
          final photoUrl = user.photo ?? '';

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                // Avatar dengan gradient border
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.purple.shade400,
                        Colors.pink.shade400,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: const EdgeInsets.all(2),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).scaffoldBackgroundColor,
                    ),
                    padding: const EdgeInsets.all(3),
                    child: ClipOval(
                      child: photoUrl.isNotEmpty
                          ? Image.network(
                              photoUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey.shade800,
                                  child: const Icon(Icons.person, color: Colors.white54),
                                );
                              },
                            )
                          : Container(
                              color: Colors.grey.shade800,
                              child: const Icon(Icons.person, color: Colors.white54, size: 40),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Nama user
                SizedBox(
                  width: 80,
                  child: Text(
                    displayName,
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
        },
      ),
    );
  }
}
