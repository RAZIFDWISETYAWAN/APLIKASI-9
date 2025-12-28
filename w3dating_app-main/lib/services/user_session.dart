import 'package:flutter/foundation.dart';

class UserSession {
  UserSession._();
  static final UserSession instance = UserSession._();

  /// Stores the full phone number including country code (e.g., +62 8123456789)
  final ValueNotifier<String?> fullPhone = ValueNotifier<String?>(null);

  void setFullPhone(String phone) {
    fullPhone.value = phone;
  }
}
