import 'package:flutter/material.dart';
import 'package:w3dating_app/welcome/onboarding_page.dart';
import 'package:w3dating_app/welcome/auth_page.dart';
import 'package:w3dating_app/welcome/splash_screen.dart';
import 'package:w3dating_app/welcome/birthday_screen.dart';
import 'package:w3dating_app/welcome/orientation.dart';
import 'package:w3dating_app/welcome/enter_birth_date.dart';
import 'package:w3dating_app/welcome/your_gender.dart';
import 'package:w3dating_app/welcome/intrested.dart';
import 'package:w3dating_app/welcome/looking_for.dart';
import 'package:w3dating_app/welcome/recent_pics.dart';
import 'package:w3dating_app/welcome/register_data.dart';
import 'package:w3dating_app/welcome/enter_name.dart';
import 'package:w3dating_app/welcome/select_gender.dart';
import 'package:w3dating_app/welcome/select_interested_in.dart';
import 'package:w3dating_app/home/home_screen.dart';
import 'package:w3dating_app/home/match_screen_page.dart';
import 'package:w3dating_app/explore/explore_screen.dart';
import 'package:w3dating_app/chat/chat_list.dart';
import 'package:w3dating_app/chat/chat_screen.dart';
import 'package:w3dating_app/wishlist/wishlist_screen.dart';
import 'package:w3dating_app/wishlist/profile_detail.dart';
import 'package:w3dating_app/profile/profile_screen.dart';
import 'package:w3dating_app/profile/edit_profile.dart';
import 'package:w3dating_app/profile/filter.dart';
import 'package:w3dating_app/profile/setting_page.dart';
import 'package:w3dating_app/profile/subscription_page.dart';
import 'package:w3dating_app/theme/app_theme.dart';
import 'package:w3dating_app/profile/change_password.dart';
import 'package:w3dating_app/privacy/privacy_policy.dart';
import 'package:w3dating_app/privacy/blocked_users.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const W3DatingApp());
}

class W3DatingApp extends StatefulWidget {
  const W3DatingApp({Key? key}) : super(key: key);

  static _W3DatingAppState of(BuildContext context) => context.findAncestorStateOfType<_W3DatingAppState>()!;

  @override
  State<W3DatingApp> createState() => _W3DatingAppState();
}

class _W3DatingAppState extends State<W3DatingApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
    // Persist selection
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString('theme_mode', mode == ThemeMode.light ? 'light' : 'dark');
    });
  }

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final modeStr = prefs.getString('theme_mode');
    if (modeStr != null) {
      setState(() {
        _themeMode = modeStr == 'light' ? ThemeMode.light : ThemeMode.dark;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'W3 Dating',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      initialRoute: '/',
      routes: {
        '/': (ctx) => const SplashScreen(),
        '/onboarding': (ctx) => const OnboardingPage(),
        '/auth': (ctx) => const AuthPage(),
        '/birthday_screen': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return BirthdayScreen(userData: args is RegisterData ? args : null);
        },
        '/orientation': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return OrientationPage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/enter_birth_date': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return EnterBirthDate(userData: args is Map<String, dynamic> ? args : null);
        },
        '/enter_name': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return EnterNamePage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/select_gender': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return SelectGenderPage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/select_interested_in': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return SelectInterestedInPage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/your_gender': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return YourGenderPage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/interested': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return InterestedPage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/looking_for': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return LookingForPage(userData: args is Map<String, dynamic> ? args : null);
        },
        '/recent_pics': (ctx) {
          final args = ModalRoute.of(ctx)?.settings.arguments;
          return RecentPicsPage(registerData: args is RegisterData ? args : null);
        },
        '/home': (ctx) => const HomeScreen(),
        '/explore': (ctx) => const ExploreScreen(),
        '/chat_list': (ctx) => const ChatListPage(),
        '/chat_screen': (ctx) => const ChatScreen(),
        '/wishlist': (ctx) => const WishlistScreen(),
        '/wishlist_profile': (ctx) => const ProfileDetail(),
        '/profile': (ctx) => const ProfileScreen(),
        '/profile/edit': (ctx) => const EditProfile(),
        '/profile/filter': (ctx) => const ProfileFilterPage(),
        '/profile/setting': (ctx) => const SettingPage(),
        '/profile/subscription': (ctx) => const SubscriptionPage(),
        '/profile/change_password': (ctx) => const ChangePasswordPage(),
        '/privacy/policy': (ctx) => const PrivacyPolicyPage(),
        '/privacy/blocked': (ctx) => const BlockedUsersPage(),
      },
    );
  }
}
