import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class AsyncErrorView extends StatelessWidget {

  final String message;
  final VoidCallback onRetry;
  final Color backgroundColor;

  const new({
    super.key,
    required this.message,
    required this.onRetry,
    this.backgroundColor = AppColors.cream,
  });



  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 17),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: AppColors.outlineGrey),
          borderRadius: BorderRadius.circular(10)
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off, size: 60, color: AppColors.outlineGrey,),
            Text(
              message, 
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.green,
                foregroundColor: AppColors.cream,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              child: const Text(
                'Retry',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          ],
        ),
      )
    );

    
  }
}