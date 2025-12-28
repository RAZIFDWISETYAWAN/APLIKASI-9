class HomeUser {
  final int? id;
  final String name;
  final DateTime? birthDate;
  final String? photo;
  final List<String> interests;
  final DateTime? createdAt;
  final String? location;

  HomeUser({
    this.id,
    required this.name,
    this.birthDate,
    this.photo,
    this.interests = const [],
    this.createdAt,
    this.location,
  });

  int? get age {
    if (birthDate == null) return null;
    final now = DateTime.now();
    int a = now.year - birthDate!.year;
    final monthDiff = now.month - birthDate!.month;
    final dayDiff = now.day - birthDate!.day;
    if (monthDiff < 0 || (monthDiff == 0 && dayDiff < 0)) {
      a--;
    }
    return a;
  }

  bool get isNew {
    if (createdAt == null) return false;
    return DateTime.now().difference(createdAt!).inDays < 7;
  }

  factory HomeUser.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(String? value) {
      if (value == null || value.isEmpty) return null;
      return DateTime.tryParse(value);
    }

    final rawInterests = json['interests'];
    final interests = <String>[];
    if (rawInterests is List) {
      for (final item in rawInterests) {
        if (item is String) interests.add(item);
      }
    }

    return HomeUser(
      id: json['id'] as int?,
      name: (json['name'] ?? json['full_name'] ?? '').toString(),
      birthDate: parseDate(json['birth_date']?.toString()),
      photo: json['photo']?.toString() ?? json['profile_photo']?.toString(),
      interests: interests,
      createdAt: parseDate(json['created_at']?.toString()),
      location: json['location']?.toString(),
    );
  }
}
