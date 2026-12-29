import 'package:flutter/material.dart';

import 'models/student_profile.dart';
import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const StudentIdApp());

class StudentIdApp extends StatefulWidget {
  const StudentIdApp({super.key});

  @override
  State<StudentIdApp> createState() => _StudentIdAppState();
}

class _StudentIdAppState extends State<StudentIdApp> {
  // Follows the phone's setting until the user flips the switch.
  ThemeMode _themeMode = ThemeMode.system;

  void _setDarkMode(bool isDark) {
    setState(() => _themeMode = isDark ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student ID',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      // MaterialApp cross-fades the two themes with AnimatedTheme.
      themeAnimationDuration: const Duration(milliseconds: 300),
      themeAnimationCurve: Curves.easeInOut,
      home: ProfileScreen(
        profile: StudentProfile.sample,
        onDarkModeChanged: _setDarkMode,
      ),
    );
  }
}
