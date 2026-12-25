import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const WastelyApp());
}

class WastelyApp extends StatefulWidget {
  const WastelyApp({super.key});

  @override
  State<WastelyApp> createState() => _WastelyAppState();
}

class _WastelyAppState extends State<WastelyApp> {
  bool _isDark = false;
  bool _isLoggedIn = false;

  void _toggleTheme() => setState(() => _isDark = !_isDark);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WASTELY Smart Bin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: _isLoggedIn
          ? MainNavigation(
              isDark: _isDark,
              onToggleTheme: _toggleTheme,
              onLogout: () => setState(() => _isLoggedIn = false),
            )
          : SplashScreen(
              isDark: _isDark,
              onToggleTheme: _toggleTheme,
              onAuthSuccess: () => setState(() => _isLoggedIn = true),
            ),
    );
  }
}
