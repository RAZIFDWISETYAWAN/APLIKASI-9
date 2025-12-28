import 'package:flutter/foundation.dart';
import 'package:w3dating_app/models/liked_user.dart';
import 'package:w3dating_app/services/api_service.dart';

class LikedYouController extends ChangeNotifier {
	static final LikedYouController _instance = LikedYouController._internal();
	factory LikedYouController() => _instance;
	static LikedYouController get instance => _instance;

	LikedYouController._internal();

	List<LikedUser> _users = [];
	bool _isLoading = false;
	String? _error;

	List<LikedUser> get users => _users;
	bool get isLoading => _isLoading;
	String? get error => _error;
	int get count => _users.length;

	/// Refresh data dari backend
	Future<void> refresh() async {
		print('=== LikedYouController.refresh() START ===');
		_isLoading = true;
		_error = null;
		notifyListeners();

		try {
			final api = ApiService();
			print('Calling fetchLikedYou()...');
			_users = await api.fetchLikedYou();
			print('Got ${_users.length} users who liked me');
			_error = null;
		} catch (e, stackTrace) {
			_error = e.toString();
			print('LikedYouController refresh error: $e');
			print('Stack trace: $stackTrace');
		} finally {
			_isLoading = false;
			notifyListeners();
			print('=== LikedYouController.refresh() END ===');
		}
	}

	/// Delete like dan update UI
	Future<bool> deleteLike(int likeId) async {
		try {
			final api = ApiService();
			final success = await api.deleteLike(likeId);
			
			if (success) {
				_users.removeWhere((u) => u.likeId == likeId);
				notifyListeners();
				return true;
			}
			return false;
		} catch (e) {
			print('LikedYouController deleteLike error: $e');
			return false;
		}
	}

	/// Filter berdasarkan tipe
	List<LikedUser> getByType(String filter) {
		if (filter == 'likes') {
			return _users.where((u) => !u.isSuperLike).toList();
		} else if (filter == 'super') {
			return _users.where((u) => u.isSuperLike).toList();
		}
		return _users;
	}
}
