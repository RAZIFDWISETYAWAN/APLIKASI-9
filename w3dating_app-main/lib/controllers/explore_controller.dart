import 'package:flutter/foundation.dart';
import 'package:w3dating_app/models/home_user.dart';
import 'package:w3dating_app/services/api_service.dart';

class ExploreController extends ChangeNotifier {
	static final ExploreController _instance = ExploreController._internal();
	factory ExploreController() => _instance;
	static ExploreController get instance => _instance;

	ExploreController._internal();

	List<HomeUser> _users = [];
	bool _isLoading = false;
	String? _error;

	List<HomeUser> get users => _users;
	bool get isLoading => _isLoading;
	String? get error => _error;
	int get count => _users.length;

	/// Refresh data dari backend
	Future<void> refresh() async {
		print('=== ExploreController.refresh() START ===');
		_isLoading = true;
		_error = null;
		notifyListeners();

		try {
			final api = ApiService();
			print('Calling fetchExplore()...');
			_users = await api.fetchExplore();
			print('Got ${_users.length} explore users');
			_error = null;
		} catch (e, stackTrace) {
			_error = e.toString();
			print('ExploreController refresh error: $e');
			print('Stack trace: $stackTrace');
		} finally {
			_isLoading = false;
			notifyListeners();
			print('=== ExploreController.refresh() END ===');
		}
	}

	/// Get users for stories (users with photos)
	List<HomeUser> get storyUsers {
		return _users.where((u) => u.photo != null && u.photo!.isNotEmpty).toList();
	}

	/// Get users for feed
	List<HomeUser> get feedUsers {
		return _users;
	}
}
