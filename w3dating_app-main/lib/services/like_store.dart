import 'package:flutter/foundation.dart';

enum LikeStatus { none, like, superLike }

class LikedUser {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  LikeStatus status;

  LikedUser({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
    this.status = LikeStatus.none,
  });
}

class LikeStore {
  LikeStore._();
  static final LikeStore instance = LikeStore._();

  final ValueNotifier<List<LikedUser>> allUsers = ValueNotifier<List<LikedUser>>([]);

  void addUser(LikedUser user) {
    final list = List<LikedUser>.from(allUsers.value);
    // Remove if already exists
    list.removeWhere((u) => u.id == user.id);
    // Add new user
    list.add(user);
    allUsers.value = list;
  }

  void updateUserStatus(String userId, LikeStatus status) {
    final list = List<LikedUser>.from(allUsers.value);
    final index = list.indexWhere((u) => u.id == userId);
    if (index != -1) {
      list[index].status = status;
      allUsers.value = list;
    }
  }

  LikedUser? getUserById(String userId) {
    try {
      return allUsers.value.firstWhere((u) => u.id == userId);
    } catch (e) {
      return null;
    }
  }

  List<LikedUser> getLikedUsers() {
    return allUsers.value.where((u) => u.status == LikeStatus.like).toList();
  }

  List<LikedUser> getSuperLikedUsers() {
    return allUsers.value.where((u) => u.status == LikeStatus.superLike).toList();
  }

  List<LikedUser> getAllUsers() {
    return allUsers.value;
  }

  void removeUser(String userId) {
    final list = List<LikedUser>.from(allUsers.value);
    list.removeWhere((u) => u.id == userId);
    allUsers.value = list;
  }

  void clearAll() {
    allUsers.value = [];
  }
}
