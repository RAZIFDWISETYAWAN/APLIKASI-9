import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'api_config.dart';
import '../models/profile_model.dart';
import '../models/home_user.dart';
import '../models/liked_user.dart';

class ApiService {
  // Save token to local storage
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  // Get token from local storage
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Remove token from local storage
  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // Get headers with auth token
  Future<Map<String, String>> _getHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Register new user with all fields at once
  Future<Map<String, dynamic>> registerWithPhotos({
    required String phone,
    required String password,
    required String name,
    required String birthDate,
    required String gender,
    required String interestedIn,
    required List<String> photoPaths,
  }) async {
    try {
      final uri = Uri.parse(ApiConfig.register);
      final request = http.MultipartRequest('POST', uri);
      request.headers.addAll({
        'Accept': 'application/json',
      });
      
      // Add all register fields
      request.fields['phone'] = phone;
      request.fields['password'] = password;
      request.fields['full_name'] = name;  // Send as full_name (not name)
      request.fields['birth_date'] = birthDate; // format: YYYY-MM-DD
      request.fields['gender'] = gender;
      request.fields['interested_in'] = interestedIn;
      request.fields['location'] = 'Not specified';  // Temporary: backend requires this

      // Add all photos
      for (final path in photoPaths) {
        request.files.add(await http.MultipartFile.fromPath('photos[]', path));
      }

      print('=== API REQUEST ===');
      print('URL: ${ApiConfig.register}');
      print('Fields: ${request.fields}');
      print('Files: ${request.files.length} files');
      print('===================');

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);
      final data = jsonDecode(response.body);

      print('=== API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('Parsed Data: $data');
      print('====================');

      // Save token if registration successful
      if (response.statusCode == 201 || response.statusCode == 200) {
        final token = (data['token'] ?? (data['data'] != null ? data['data']['token'] : null));
        if (token is String && token.isNotEmpty) {
          await saveToken(token);
          print('✅ Token saved: $token');
        }
        return data;
      } else {
        // Return error with status code and body
        print('❌ API Error - Status: ${response.statusCode}');
        return {
          'success': false,
          'status_code': response.statusCode,
          'message': data['message'] ?? data['error'] ?? response.body ?? 'Registration failed',
          'full_response': data,
        };
      }
    } catch (e) {
      print('=== API ERROR ===');
      print('Exception: $e');
      print('==================');
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Login user with phone and password
  static Future<Map<String, dynamic>> login(
    String phone,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.login),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'phone': phone,
          'password': password,
        }),
      );

      print('=== LOGIN RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('====================');

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        // Save token if login successful
        if (data['token'] != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', data['token']);
          print('Token saved: ${data['token']}');
        }
        return {
          'success': true,
          'token': data['token'],
          'message': data['message'] ?? 'Login successful',
          'user': data['user'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      print('=== LOGIN ERROR ===');
      print('Exception: $e');
      print('==================');
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Logout user
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.logout),
        headers: await _getHeaders(),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Remove token if logout successful
        await removeToken();
      }

      return data;
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Get current user
  Future<Map<String, dynamic>> getCurrentUser() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.me),
        headers: await _getHeaders(),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Get current user profile as ProfileModel
  Future<ProfileModel?> getProfile() async {
    try {
      final headers = await _getHeaders();
      print('=== FETCHING PROFILE ===');
      print('URL: ${ApiConfig.me}');
      print('Headers: $headers');
      
      final response = await http.get(
        Uri.parse(ApiConfig.me),
        headers: headers,
      );

      print('=== PROFILE RESPONSE ===');
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');
      print('=======================');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true && data['data'] != null) {
          final profile = ProfileModel.fromJson(data['data']);
          print('✅ Profile loaded: ${profile.fullName}');
          print('   Photo: ${profile.profilePhoto}');
          print('   Photos count: ${profile.photos.length}');
          return profile;
        }
      } else {
        print('❌ Profile fetch failed: ${response.statusCode}');
        print('   Body: ${response.body}');
      }
      return null;
    } catch (e, stackTrace) {
      print('=== PROFILE ERROR ===');
      print('Exception: $e');
      print('Stack: $stackTrace');
      print('====================');
      return null;
    }
  }

  // Get home users list
  Future<List<HomeUser>> getHomeUsers() async {
    try {
      final headers = await _getHeaders();
      final url = ApiConfig.homeProfiles;
      print('GET $url');
      final response = await http.get(Uri.parse(url), headers: headers);
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final list = data['data'] as List?;
        if (list != null) {
          return list.map((e) => HomeUser.fromJson(e as Map<String, dynamic>)).toList();
        }
      }
      return [];
    } catch (e, s) {
      print('Home users error: $e');
      print(s);
      return [];
    }
  }

  /// Get explore users (all users except current user)
  /// Uses endpoint: GET /api/explore
  Future<List<HomeUser>> fetchExplore() async {
    try {
      final headers = await _getHeaders();
      final url = '${ApiConfig.baseUrl}/explore';
      print('=== FETCH EXPLORE ===');
      print('GET $url');
      final response = await http.get(Uri.parse(url), headers: headers);
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');
      print('====================');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final list = data['data'] as List?;
          if (list != null) {
            print('Found ${list.length} explore users');
            return list.map((e) => HomeUser.fromJson(e as Map<String, dynamic>)).toList();
          }
        }
      } else {
        print('ERROR: Status ${response.statusCode}');
        print('Response: ${response.body}');
      }
    } catch (e, s) {
      print('fetchExplore exception: $e');
      print(s);
    }
    return [];
  }

  Future<List<LikedUser>> getLikedYou(int myId) async {
    try {
      final headers = await _getHeaders();
      final response = await http.get(Uri.parse(ApiConfig.likedYou(myId)), headers: headers);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final list = data['data'] as List?;
        if (list != null) {
          return list
              .map((e) => LikedUser.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      } else {
        print('LikedYou error: ${response.statusCode}');
        print('Body: ${response.body}');
      }
    } catch (e, s) {
      print('LikedYou exception: $e');
      print(s);
    }
    return [];
  }

  Future<List<LikedUser>> getLikedYouMe() async {
    try {
      final headers = await _getHeaders();
      final url = ApiConfig.likedYouMe;
      print('GET $url');
      final response = await http.get(Uri.parse(url), headers: headers);
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final list = data['data'] as List?;
        if (list != null) {
          return list
              .map((e) => LikedUser.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
    } catch (e, s) {
      print('LikedYouMe exception: $e');
      print(s);
    }
    return [];
  }

  /// Fetch users who liked the authenticated user
  /// Uses endpoint: GET /api/likes/received
  Future<List<LikedUser>> fetchLikedYou() async {
    try {
      final headers = await _getHeaders();
      final url = '${ApiConfig.baseUrl}/likes/received';
      print('=== FETCH LIKED YOU ===');
      print('GET $url');
      final response = await http.get(Uri.parse(url), headers: headers);
      print('Status: ${response.statusCode}');
      print('Body: ${response.body}');
      print('=====================');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final list = data['data'] as List?;
          if (list != null) {
            print('Found ${list.length} users who liked you');
            return list
                .map((e) => LikedUser.fromJson(e as Map<String, dynamic>))
                .toList();
          }
        }
      } else {
        print('ERROR: Status ${response.statusCode}');
        print('Response: ${response.body}');
      }
    } catch (e, s) {
      print('fetchLikedYou exception: $e');
      print(s);
    }
    return [];
  }

  Future<bool> deleteLike(int likeId) async {
    try {
      final headers = await _getHeaders();
      final url = '${ApiConfig.baseUrl}/likes/$likeId';
      print('DELETE $url');
      final response = await http.delete(Uri.parse(url), headers: headers);
      print('Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        print('Like deleted successfully');
        return true;
      }
      print('Delete failed: ${response.body}');
    } catch (e, s) {
      print('deleteLike exception: $e');
      print(s);
    }
    return false;
  }

  Future<bool> sendLike({required int toUserId, bool superLike = false}) async {
    try {
      final headers = await _getHeaders();
      final body = jsonEncode({
        'to_user_id': toUserId,
        'type': superLike ? 'superlike' : 'like',
      });

      final response = await http.post(
        Uri.parse(ApiConfig.like),
        headers: headers,
        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }

      print('sendLike error: ${response.statusCode}');
      print('Body: ${response.body}');
    } catch (e, s) {
      print('sendLike exception: $e');
      print(s);
    }
    return false;
  }

  // Get all users
  Future<Map<String, dynamic>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.users),
        headers: await _getHeaders(),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Posts API
  Future<Map<String, dynamic>> getPosts({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/posts?page=$page'),
        headers: await _getHeaders(),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> createPost({String? caption, String? image}) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/posts'),
        headers: await _getHeaders(),
        body: jsonEncode({'caption': caption, 'image': image}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> updatePost(int id, {String? caption, String? image}) async {
    try {
      final response = await http.put(
        Uri.parse('${ApiConfig.baseUrl}/posts/$id'),
        headers: await _getHeaders(),
        body: jsonEncode({'caption': caption, 'image': image}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> deletePost(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('${ApiConfig.baseUrl}/posts/$id'),
        headers: await _getHeaders(),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> likePost(int id) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/posts/$id/like'),
        headers: await _getHeaders(),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  // Comments API
  Future<Map<String, dynamic>> getComments(int postId, {int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/posts/$postId/comments?page=$page'),
        headers: await _getHeaders(),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> addComment(int postId, String comment) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/posts/$postId/comments'),
        headers: await _getHeaders(),
        body: jsonEncode({'comment': comment}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: ${e.toString()}'};
    }
  }

  // Get user by ID
  Future<Map<String, dynamic>> getUserById(int id) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.userById(id)),
        headers: await _getHeaders(),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Update user
  Future<Map<String, dynamic>> updateUser(int id, Map<String, dynamic> data) async {
    try {
      final response = await http.put(
        Uri.parse(ApiConfig.userById(id)),
        headers: await _getHeaders(),
        body: jsonEncode(data),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}'
      };
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
}
