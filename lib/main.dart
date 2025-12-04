import 'package:flutter/material.dart';

import 'Job/home.dart';
import 'Job/listjob.dart';

void main() {
  runApp(const UcHubApp());
}

class AppColors {
  static const Color backgroundCream = Color(0xFFFFF8F4);
  static const Color gradientStart = Color(0xFFFF8C42);
  static const Color gradientEnd = Color(0xFFFF3E8D);
  static const Color textDark = Color(0xFF2D3436);
  static const Color textGrey = Color(0xFF636E72);
  static const Color textLightGrey = Color(0xFFB2B2B2);
}

class UcHubApp extends StatelessWidget {
  const UcHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UC HUB Landing Page',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundCream,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.gradientStart),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/job-list': (context) => const JobListingPage(),
      },
    );
  }
}