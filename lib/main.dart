import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtube_lite/core/constants/app_colors.dart';
import 'package:youtube_lite/presentations/home/screen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Youtube Lite',
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          primary: AppColors.youtubePrimary,
          surface: AppColors.surfaceDark,
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.backgroundDark,
          elevation: 0,
          systemOverlayStyle:SystemUiOverlayStyle.light,
        ),
        splashColor: AppColors.youtubePrimary.withValues(alpha: 0.12),
        highlightColor: AppColors.youtubePrimary.withValues(alpha: 0.06),
        useMaterial3: true
      ),
      home: const HomeScreen()
    );
  }
}
