import 'package:flutter/material.dart';
import 'package:w3dating_app/main.dart';
import 'package:w3dating_app/services/user_session.dart';
import 'package:w3dating_app/services/like_store.dart';
import 'package:w3dating_app/change_password_page.dart';
import 'package:w3dating_app/welcome/onboarding_page.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({Key? key}) : super(key: key);

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  double maxDistance = 40;
  RangeValues ageRange = const RangeValues(18, 30);

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'Logout',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.blue)),
          ),
          TextButton(
            onPressed: () {
              // Clear all local session data
              UserSession.instance.setFullPhone('');
              LikeStore.instance.clearAll();

              // Navigate to login/onboarding and clear stack
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const OnboardingPage(),
                ),
                (route) => false,
              );

              // Show logout confirmation
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('You have been logged out'),
                  duration: Duration(seconds: 2),
                  backgroundColor: Color.fromARGB(255, 76, 76, 76),
                ),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4A254A),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Settings',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onBackground,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    // Account
                    const Text(
                      'Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSettingItem(
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      value: 'Open',
                      showArrow: true,
                      onTap: () => Navigator.pushNamed(context, '/profile'),
                    ),
                    _buildSettingItem(
                      icon: Icons.lock_outline,
                      title: 'Change Password',
                      value: 'Update',
                      showArrow: true,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ChangePasswordPage(),
                          ),
                        );
                      },
                    ),
                    
                    const SizedBox(height: 24),
                    // Appearance
                    const Text(
                      'Appearance',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // (Theme toggle below)
                    
                    const SizedBox(height: 24),
                    // Privacy
                    const Text(
                      'Privacy',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSettingItem(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      value: 'View',
                      showArrow: true,
                      onTap: () => Navigator.pushNamed(context, '/privacy/policy'),
                    ),
                    _buildSettingItem(
                      icon: Icons.block,
                      title: 'Blocked Users',
                      value: 'Manage',
                      showArrow: true,
                      onTap: () => Navigator.pushNamed(context, '/privacy/blocked'),
                    ),

                    const SizedBox(height: 24),
                    // Session
                    const Text(
                      'Session',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.logout, color: Colors.white70),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Logout',
                              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                          TextButton(
                            onPressed: _showLogoutConfirmation,
                            child: const Text('Log out', style: TextStyle(color: Color(0xFFFF3F80))),
                          ),
                        ],
                      ),
                    ),
                    // Maximum Distance
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                             Text(
                               'Maximum Distance',
                               style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)),
                             ),
                              Text(
                              '${maxDistance.toInt()}km',
                              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color(0xFFFF3F80),
                              inactiveTrackColor: Colors.white24,
                              thumbColor: const Color(0xFFFF3F80),
                              overlayColor: const Color(0x33FF3F80),
                              trackHeight: 4,
                            ),
                            child: Slider(
                              value: maxDistance,
                              min: 1,
                              max: 100,
                              onChanged: (value) {
                                setState(() {
                                  maxDistance = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Show Me
                    _buildSettingItem(
                      title: 'Show Me',
                      value: 'Women',
                      showArrow: true,
                    ),
                    
                    // Age Range
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                                Text(
                                  'Age Range',
                                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)),
                                ),
                              Text(
                                '${ageRange.start.toInt()} - ${ageRange.end.toInt()}',
                                style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
                              ),
                    // Theme mode toggle
                    Container(
                      margin: const EdgeInsets.only(top: 12, bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.brightness_6, color: Colors.amber),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dark Mode',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.onSurface,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Switch between light and dark appearance',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          StatefulBuilder(
                            builder: (context, setSB) {
                              // Try to read app's current theme mode (fallback to system)
                              bool value = Theme.of(context).brightness == Brightness.dark;
                              return Switch(
                                value: value,
                                onChanged: (v) {
                                  // Access app state to set theme mode
                                  try {
                                    // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
                                    final app = W3DatingApp.of(context);
                                    app.setThemeMode(v ? ThemeMode.dark : ThemeMode.light);
                                    setSB(() {});
                                    setState(() {});
                                  } catch (_) {
                                    // If accessor not available, do nothing
                                  }
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color(0xFFFF3F80),
                              inactiveTrackColor: Colors.white24,
                              thumbColor: const Color(0xFFFF3F80),
                              overlayColor: const Color(0x33FF3F80),
                              trackHeight: 4,
                              rangeThumbShape: const RoundRangeSliderThumbShape(
                                enabledThumbRadius: 10,
                              ),
                            ),
                            child: RangeSlider(
                              values: ageRange,
                              min: 18,
                              max: 70,
                              onChanged: (values) {
                                setState(() {
                                  ageRange = values;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    IconData? icon,
    required String title,
    required String value,
    bool showArrow = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2932),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.white70),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          if (showArrow)
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white70,
              size: 16,
            ),
        ],
      ),
    ),
    );
  }
}
