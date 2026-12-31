import 'package:flutter/material.dart';
import '../core/colors.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Spacer(),
        Center(child: Text('facebook', style: TextStyle(color: AppColors.blue, fontSize: 48, fontWeight: FontWeight.bold))),
        Spacer(),
        Text('from', style: TextStyle(color: AppColors.gray, fontSize: 14)),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.all_inclusive, color: AppColors.black), SizedBox(width: 4), Text('Meta', style: TextStyle(color: AppColors.black, fontSize: 18, fontWeight: FontWeight.bold))]),
        SizedBox(height: 24),
      ]),
    );
  }
}