import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class MacroItem extends StatelessWidget {

  final String label;
  final double amountGrams;
  final double progressValue;
  final Color color;

  const new({
    super.key,
    required this.label,
    required this.amountGrams,
    required this.progressValue,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(

      tween: Tween<double>(end: progressValue),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Column(
          spacing: 6,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 72,
                  height: 72,
                  child: CircularProgressIndicator(
                    value: value,
                    strokeWidth: 5,
                    color: color,
                    backgroundColor: color.withValues(alpha: 0.2),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${(value * 100).round()}%",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppColors.charcoal,
                      ),
                    ),
                    Text(
                      "${amountGrams.round()}g",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppColors.charcoal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
          ],
        );
      },
    );
  }
}