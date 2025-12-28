enum LikedType { like, superLike }

class LikedUser {
  final int? likeId;
  final int id;
  final String name;
  final String? photo;
  final LikedType type;

  const LikedUser({
    this.likeId,
    required this.id,
    required this.name,
    required this.photo,
    required this.type,
  });

  bool get isSuperLike => type == LikedType.superLike;

  factory LikedUser.fromJson(Map<String, dynamic> json) {
    // Accept multiple possible keys to stay resilient to backend variations
    final rawType = (json['like_type'] ?? json['type'] ?? json['status'] ?? json['likeType'] ?? '').toString().toLowerCase();
    final type = rawType.contains('super') ? LikedType.superLike : LikedType.like;

    final likeIdValue = json['like_id'];
    final likeId = likeIdValue is int ? likeIdValue : int.tryParse(likeIdValue?.toString() ?? '');

    final idValue = json['id'] ?? json['user_id'] ?? json['liked_by_id'] ?? json['uid'];
    final id = idValue is int ? idValue : int.tryParse(idValue?.toString() ?? '') ?? 0;

    final name = json['name'] ?? json['full_name'] ?? json['fullName'] ?? '';
    final photo = json['photo'] ?? json['profile_photo'] ?? json['avatar'] ?? json['image'];

    return LikedUser(
      likeId: likeId,
      id: id,
      name: name.toString(),
      photo: photo == null ? null : photo.toString(),
      type: type,
    );
  }
}
