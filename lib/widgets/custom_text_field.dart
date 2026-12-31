import 'package:flutter/material.dart';
import '../core/colors.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool isPassword;

  const CustomTextField({super.key, required this.hint, required this.controller, required this.validator, this.isPassword = false});

  @override
  Widget build(BuildContext context) {
    return _FieldBody(hint: hint, controller: controller, validator: validator, isPassword: isPassword);
  }
}

class _FieldBody extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool isPassword;
  const _FieldBody({required this.hint, required this.controller, required this.validator, required this.isPassword});
  @override
  State<_FieldBody> createState() => _FieldBodyState();
}

class _FieldBodyState extends State<_FieldBody> {
  bool _obscure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscure : false,
      cursorColor: AppColors.blue,
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(color: AppColors.gray, fontSize: 16),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.all(16),
        suffixIcon: widget.isPassword ? IconButton(icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: AppColors.gray), onPressed: () => setState(() => _obscure = !_obscure)) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.gray, width: 2)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.gray, width: 2)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.blue, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.errorRed, width: 2)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.errorRed, width: 2)),
      ),
      validator: widget.validator,
    );
  }
}