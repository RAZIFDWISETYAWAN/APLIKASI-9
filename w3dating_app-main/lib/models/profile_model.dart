class ProfileModel {
  final int id;
  final String fullName;
  final String phone;
  final int? age;
  final String? gender;
  final String? interestedIn;
  final String? location;
  final String? birthDate;
  final String? profilePhoto;
  final List<PhotoModel> photos;
  final int superLikes;
  final int boosts;
  final int likesReceived;
  final int views;
  final SubscriptionModel subscription;
  final int completion; // 0-100

  ProfileModel({
    required this.id,
    required this.fullName,
    required this.phone,
    this.age,
    this.gender,
    this.interestedIn,
    this.location,
    this.birthDate,
    this.profilePhoto,
    required this.photos,
    required this.superLikes,
    required this.boosts,
    required this.likesReceived,
    required this.views,
    required this.subscription,
    required this.completion,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] ?? 0,
      fullName: json['full_name'] ?? '',
      phone: json['phone'] ?? '',
      age: json['age'],
      gender: json['gender'],
      interestedIn: json['interested_in'],
      location: json['location'],
      birthDate: json['birth_date'],
      profilePhoto: json['profile_photo'],
      photos: (json['photos'] as List?)
              ?.map((p) => PhotoModel.fromJson(p))
              .toList() ??
          [],
      superLikes: json['super_likes'] ?? 0,
      boosts: json['boosts'] ?? 0,
      likesReceived: json['likes_received'] ?? 0,
      views: json['views'] ?? 0,
      subscription: SubscriptionModel.fromJson(json['subscription'] ?? {}),
      completion: json['completion'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'phone': phone,
      'age': age,
      'gender': gender,
      'interested_in': interestedIn,
      'location': location,
      'birth_date': birthDate,
      'profile_photo': profilePhoto,
      'photos': photos.map((p) => p.toJson()).toList(),
      'super_likes': superLikes,
      'boosts': boosts,
      'likes_received': likesReceived,
      'views': views,
      'subscription': subscription.toJson(),
      'completion': completion,
    };
  }
}

class PhotoModel {
  final int id;
  final int userId;
  final String photoPath;
  final bool isProfile;

  PhotoModel({
    required this.id,
    required this.userId,
    required this.photoPath,
    required this.isProfile,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      photoPath: json['photo_path'] ?? '',
      isProfile: json['is_profile'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'photo_path': photoPath,
      'is_profile': isProfile,
    };
  }
}

class SubscriptionModel {
  final String plan;
  final bool isActive;
  final String? expiresAt;

  SubscriptionModel({
    required this.plan,
    required this.isActive,
    this.expiresAt,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      plan: json['plan'] ?? 'free',
      isActive: json['is_active'] ?? false,
      expiresAt: json['expires_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plan': plan,
      'is_active': isActive,
      'expires_at': expiresAt,
    };
  }
}
