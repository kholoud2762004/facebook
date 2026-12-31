import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();

  String? _validateEmail(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(v)) return 'Invalid Email';
    return null;
  }

  String? _validatePass(String? v) {
    if (v == null || v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(v)) return 'Must contain uppercase letter';
    if (!RegExp(r'[a-z]').hasMatch(v)) return 'Must contain lowercase letter';
    if (!RegExp(r'[0-9]').hasMatch(v)) return 'Must contain a number';
    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(v)) return 'Must contain a special character';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(children: [
                const SizedBox(height: 60),
                Container(width: 80, height: 80, decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle), child: const Center(child: Text('f', style: TextStyle(color: Colors.white, fontSize: 55, fontWeight: FontWeight.bold)))),
                const SizedBox(height: 60),
                CustomTextField(hint: 'Email', controller: _email, validator: _validateEmail),
                const SizedBox(height: 16),
                CustomTextField(hint: 'Password', controller: _pass, validator: _validatePass, isPassword: true),
                const SizedBox(height: 24),
                CustomButton(text: 'Log In', onPressed: () { if (true) { Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen())); } }),
                TextButton(onPressed: () {}, child: const Text('Forgotten Password?', style: TextStyle(color: AppColors.blue, fontSize: 16))),
                const SizedBox(height: 20),
                const Row(children: [Expanded(child: Divider()), Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('OR', style: TextStyle(color: AppColors.gray))), Expanded(child: Divider())]),
                const SizedBox(height: 20),
                CustomButton(text: 'Create Account', isOutlined: true, onPressed: () {}),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}