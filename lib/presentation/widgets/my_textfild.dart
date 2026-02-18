import 'package:flutter/material.dart';
import 'package:projeto_app_hortifruit/presentation/helpers/app_color.dart';

class MyTextfild extends StatelessWidget {
  final TextEditingController controller;
  final String text;
  final IconData icon;
  const MyTextfild({
    super.key,
    required this.controller,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: text,
          hintStyle: TextStyle(color: AppColors.textlight),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),

            borderSide: BorderSide(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
