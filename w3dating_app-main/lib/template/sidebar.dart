import 'package:flutter/material.dart';
import 'package:w3dating_app/main.dart';
import 'package:w3dating_app/settings_page.dart';
import 'package:w3dating_app/services/user_session.dart';
import 'package:w3dating_app/services/api_service.dart';
import 'package:w3dating_app/models/profile_model.dart';

class SideBar extends StatefulWidget {
  const SideBar({Key? key}) : super(key: key);

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  ProfileModel? _currentUser;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await ApiService().getProfile();
      if (mounted) {
        setState(() {
          _currentUser = profile;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('❌ Failed to load profile in sidebar: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _getInitial(String? name) {
    if (name == null || name.isEmpty) return '?';
    return name[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Drawer(
      backgroundColor: scheme.surface,
      child: SafeArea(
        child: Column(
          children: [
            // Profile header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/profile'),
                child: _isLoading
                    ? Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.grey[300],
                            child: const CircularProgressIndicator(strokeWidth: 2),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 18,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  height: 14,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          // Profile image with fallback to initial
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: scheme.primary,
                            child: Text(
                              _getInitial(_currentUser?.fullName),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Name and phone
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _currentUser?.fullName ?? 'Guest User',
                                  style: TextStyle(
                                    color: scheme.onSurface,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _currentUser?.phone ?? 'Not logged in',
                                  style: TextStyle(
                                    color: scheme.primary,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          // Menu button
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(Icons.menu, color: scheme.onSurface),
                          ),
                        ],
                      ),
              ),
            ),
            Divider(color: scheme.onSurface.withOpacity(0.08)),
            // Menu items
            _MenuItem(
              icon: Icons.home_outlined,
              label: 'Home',
              onTap: () => Navigator.pushNamed(context, '/home'),
            ),
            _MenuItem(
              icon: Icons.favorite_border,
              label: 'W3Dating Package',
              onTap: () => Navigator.pushNamed(context, '/profile/subscription'),
            ),
            _MenuItem(
              icon: Icons.list_alt,
              label: 'Package List',
              onTap: () {},
            ),
            _MenuItem(
              icon: Icons.waving_hand_outlined,
              label: 'Welcome',
              onTap: () {},
            ),
            _MenuItem(
              icon: Icons.grid_view,
              label: 'Components',
              onTap: () {},
            ),
            _MenuItem(
              icon: Icons.settings_outlined,
              label: 'Settings',
              onTap: () {
                print('OPEN SETTINGS');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
              },
            ),
            _MenuItem(
              icon: Icons.person_outline,
              label: 'Profile',
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),
            _MenuItem(
              icon: Icons.logout,
              label: 'Logout',
              onTap: () => Navigator.pushReplacementNamed(context, '/onboarding'),
            ),
            const Spacer(),
            // Dark mode toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  Icon(Icons.dark_mode, color: scheme.onSurface.withOpacity(0.6)),
                  const SizedBox(width: 12),
                  Text(
                    'Dark Mode',
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: Theme.of(context).brightness == Brightness.dark,
                    onChanged: (v) {
                      try {
                        final app = W3DatingApp.of(context);
                        app.setThemeMode(v ? ThemeMode.dark : ThemeMode.light);
                      } catch (_) {}
                    },
                    activeColor: scheme.primary,
                  ),
                ],
              ),
            ),
            // App version
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'W3Dating - Dating App',
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'App Version 1.1',
                    style: TextStyle(
                      color: scheme.onSurface.withOpacity(0.6),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: scheme.onSurface),
      title: Text(
        label,
        style: TextStyle(
          color: scheme.onSurface,
          fontSize: 16,
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: scheme.onSurface.withOpacity(0.6)),
      onTap: onTap,
    );
  }
}