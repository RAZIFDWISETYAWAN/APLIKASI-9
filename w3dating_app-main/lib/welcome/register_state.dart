import 'register_data.dart';

/// Shared RegisterData instance for the entire onboarding flow.
final RegisterData registerData = RegisterData();

/// Singleton holder so every step shares the same RegisterData instance.
class RegisterState {
  RegisterState._();
  static final RegisterState instance = RegisterState._();

  final RegisterData data = registerData;

  void reset() {
    data.clear();
  }
}
