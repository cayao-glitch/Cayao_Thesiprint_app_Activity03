// Main entry point of the Thesis Printing Reservation App
// This app demonstrates all 10 form and input handling requirements (Activity 3)
// AND all 10 navigation requirements (Activity 4)

import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/about_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/navigation_demo_screen.dart';
import 'utils/app_theme.dart';

void main() => runApp(const DocumentTrackerApp());

class DocumentTrackerApp extends StatelessWidget {
  const DocumentTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thesis Printing Reservation',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      // REQUIREMENT 7 (ACTIVITY 4): Named routes for navigation
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/about': (context) => const AboutScreen(),
        '/contact': (context) => const ContactScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/navigation-demo': (context) => const NavigationDemoScreen(),
      },
    );
  }
}
