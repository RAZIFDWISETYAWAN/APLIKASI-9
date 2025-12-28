import 'dart:io';

/// Centralized registration data model
class RegisterData {
  String phone = '';
  String password = '';
  String name = '';
  String birthDate = '';
  String gender = '';
  String interestedIn = '';
  final List<File> photos = [];

  void clear() {
    phone = '';
    password = '';
    name = '';
    birthDate = '';
    gender = '';
    interestedIn = '';
    photos.clear();
  }
}
