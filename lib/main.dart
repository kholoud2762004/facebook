import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'core/colors.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook',
      theme: ThemeData(scaffoldBackgroundColor: Colors.white, primaryColor: AppColors.blue),
      home: const SplashScreen(),
    );
  }
}