import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

void showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: AppColors.cream, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.cream,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red.shade400,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(13),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        duration: const Duration(seconds: 3),
      ),
      snackBarAnimationStyle: AnimationStyle(
        duration: const Duration(milliseconds: 450),
        reverseDuration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,      // slides up with a slight bounce
        reverseCurve: Curves.easeInCubic, // leaves quickly and smoothly
      ),
    );
}