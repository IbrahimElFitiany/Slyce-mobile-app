import 'package:flutter/material.dart';
import 'package:slyce/features/meal/domain/models/nutrition_info.dart';
import 'package:slyce/features/meal/presentation/widgets/NutritionVisualizerSection/nutrition_info_sheet.dart';
import 'package:slyce/features/meal/presentation/widgets/NutritionVisualizerSection/macro_item.dart';
import 'package:slyce/shared/app_colors.dart';

class NutritionVisualizer extends StatelessWidget {

  final NutritionInfo nutritionInfo;

  const new({
    super.key,
    required this.nutritionInfo,
  });

  @override
  Widget build(BuildContext context) {
    
    return Container(
      padding: EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20,
        children: [
          // total cals and view full nutrition button
          Stack(
            alignment: Alignment.center,
            children: [

              // total Calories Column
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: nutritionInfo.calories,
                      end: nutritionInfo.calories,
                    ),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return Text(
                        '${value.toStringAsFixed(0)} kcal',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.charcoal,
                        ),
                      );
                    },
                  ),
                  const Text(
                    "Total Calories",
                    style: TextStyle(
                      color: AppColors.charcoal,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              // arrow button
              Positioned(
                right: 0,
                top: -7,
                child: IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) => NutritionInfoSheet(nutritionInfo: nutritionInfo),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward, color: AppColors.charcoal),
                    iconSize: 22,
                    constraints: const BoxConstraints(),
                    style: IconButton.styleFrom(
                      padding: const EdgeInsets.all(5),
                      side: const BorderSide(
                        color: AppColors.outlineGrey,
                      ),
                    ),
                  ),
              ),
            ],
          ),
          // Macros breakdown
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MacroItem(
                label: "Protein",
                amountGrams: nutritionInfo.protein,
                progressValue: nutritionInfo.proteinRatio,
                color: Colors.green,
              ),
              MacroItem(
                label: "Fats",
                amountGrams: nutritionInfo.totalFat,
                progressValue: nutritionInfo.fatRatio,
                color: Colors.deepOrange,
              ),
              MacroItem(
                label: "Carbs",
                amountGrams: nutritionInfo.totalCarbohydrate,
                progressValue: nutritionInfo.carbsRatio,
                color: Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }
}