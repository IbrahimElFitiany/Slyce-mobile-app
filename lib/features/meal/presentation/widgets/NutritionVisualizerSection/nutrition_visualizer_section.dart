import 'package:flutter/widgets.dart';
import 'package:slyce/features/meal/domain/models/nutrition_info.dart';
import 'package:slyce/features/meal/presentation/widgets/NutritionVisualizerSection/nutrition_visualizer.dart';
import 'package:slyce/shared/app_colors.dart';

class NutritionVisualizerSection extends StatelessWidget {

  final NutritionInfo nutritionInfo;

  const new({super.key, required this.nutritionInfo});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: [
        const Text(
          "Nutrition Info",
          style: TextStyle(
            fontSize: 19,
            letterSpacing: -0.15,
            fontWeight: FontWeight.bold,
            color: AppColors.charcoal,
          ),
        ),
        NutritionVisualizer(nutritionInfo: nutritionInfo),
      ],
    );
  }
}