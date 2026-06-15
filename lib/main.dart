import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const WallpaperHub());
}

class WallpaperHub extends StatelessWidget {
  const WallpaperHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wallpaper Hub',
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}