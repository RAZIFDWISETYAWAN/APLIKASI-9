import 'package:flutter/material.dart';
import 'package:w3dating_app/main.dart';
import 'package:w3dating_app/services/user_session.dart';
import 'package:w3dating_app/services/like_store.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: scheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: TextStyle(
            color: scheme.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Section
            _buildSectionTitle('Account', scheme),
            _buildSettingsTile(
              context: context,
              icon: Icons.person_outline,
              title: 'Edit Profile',
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),
            _buildSettingsTile(
              context: context,
              icon: Icons.lock_outline,
              title: 'Change Password',
              onTap: () => Navigator.pushNamed(context, '/profile/change_password'),
            ),
            const SizedBox(height: 24),

            // Appearance Section
            _buildSectionTitle('Appearance', scheme),
            _buildDarkModeToggle(context, scheme),
            const SizedBox(height: 24),

            // Privacy Section
            _buildSectionTitle('Privacy', scheme),
            _buildSettingsTile(
              context: context,
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              onTap: () => Navigator.pushNamed(context, '/privacy/policy'),
            ),
            _buildSettingsTile(
              context: context,
              icon: Icons.block,
              title: 'Blocked Users',
              onTap: () => Navigator.pushNamed(context, '/privacy/blocked'),
            ),
            const SizedBox(height: 24),

            // Session Section
            _buildSectionTitle('Session', scheme),
            _buildLogoutButton(context, scheme),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ColorScheme scheme) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          color: scheme.onSurface,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: scheme.outline.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: scheme.onSurface.withOpacity(0.7), size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: scheme.onSurface,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: scheme.onSurface.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDarkModeToggle(BuildContext context, ColorScheme scheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outline.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.dark_mode_outlined, color: scheme.onSurface.withOpacity(0.7), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Dark Mode',
              style: TextStyle(
                color: scheme.onSurface,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          StatefulBuilder(
            builder: (context, setSwitchState) {
              bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
              return Switch(
                value: isDarkMode,
                onChanged: (value) {
                  try {
                    final app = W3DatingApp.of(context);
                    app.setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
                    setSwitchState(() {});
                  } catch (e) {
                    print('Error changing theme: $e');
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, ColorScheme scheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.logout, color: Colors.red, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Logout',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              // Clear local user data
              UserSession.instance.setFullPhone('');
              LikeStore.instance.clearAll();
              // Navigate to Auth and remove all history
              Navigator.pushNamedAndRemoveUntil(context, '/auth', (route) => false);
            },
            child: Text(
              'Confirm',
              style: TextStyle(
                color: Colors.red,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
