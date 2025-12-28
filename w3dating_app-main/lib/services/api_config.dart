class ApiConfig {
  // Central API base URL
  // Android emulator (AVD): use 10.0.2.2 to reach host machine
  // iOS simulator: localhost
  // Physical device: replace with your computer IP
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // API Endpoints
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String logout = '$baseUrl/logout';
  static const String me = '$baseUrl/me';
  static const String users = '$baseUrl/users';
  static const String home = '$baseUrl/home';
  static const String homeProfiles = '$baseUrl/home-profiles';
  static const String like = '$baseUrl/like';
  static String profile(int id) => '$baseUrl/profile/$id';
  static String likedYou(int myId) => '$baseUrl/liked-you/$myId';
  static const String likedYouMe = '$baseUrl/liked-you';
  
  // Helper method to get user by id
  static String userById(int id) => '$baseUrl/users/$id';
}
