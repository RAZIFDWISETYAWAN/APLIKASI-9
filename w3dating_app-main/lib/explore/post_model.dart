class Post {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  String image;
  String caption;
  int likes;
  final List<String> comments;
  final DateTime timestamp;

  Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.image,
    required this.caption,
    this.likes = 0,
    List<String>? comments,
    required this.timestamp,
  }) : comments = comments ?? [];

  // Copy with method untuk mengupdate likes
  Post copyWith({
    String? id,
    String? userId,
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
      userId: userId ?? this.userId,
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
