import 'package:flutter/material.dart';
import 'package:slyce/features/meal/domain/models/nutrition_info.dart';
import 'package:slyce/shared/app_colors.dart';

class NutritionInfoSheet extends StatelessWidget {

  final NutritionInfo nutritionInfo;

  const new({
    super.key,
    required this.nutritionInfo,
  });

  @override
  Widget build(BuildContext context) {
    
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          
          Container(
            width: 40,
            height: 4,
            margin: EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: AppColors.grey,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Flexible(
            child: SingleChildScrollView(
              child: Container(
                
                decoration: BoxDecoration(
                  color: AppColors.cream,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title
                    const Text(
                      'Nutrition Facts',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      '1 serving per container',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Serving size 1 serving',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Thick Divider
                    Container(height: 8, color: AppColors.charcoal, margin: const EdgeInsets.symmetric(vertical: 6)),

                    // Calories Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Amount per serving',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Calories',
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                            ),
                          ],
                        ),
                        Text(
                          '${nutritionInfo.calories.round()}',
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),

                    // Medium Divider
                    Container(height: 4, color: AppColors.charcoal, margin: const EdgeInsets.symmetric(vertical: 6)),

                    // % Daily Value Header
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '% Daily Value*',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Divider(color: AppColors.charcoal, thickness: 1, height: 4),

                    // Nutrients Rows
                    _buildNutrientRow('Total Fat', '${nutritionInfo.totalFat.toStringAsFixed(1)}g', '${_calcDv(nutritionInfo.totalFat, 78)}%', isBold: true),
                    _buildNutrientRow('Saturated Fat', '${nutritionInfo.saturatedFat.toStringAsFixed(1)}g', '${_calcDv(nutritionInfo.saturatedFat, 20)}%', indent: 16),
                    _buildNutrientRow('Trans Fat', '${nutritionInfo.transFat.toStringAsFixed(1)}g', null, indent: 16, isItalic: true),
                    _buildNutrientRow('Cholesterol', '${nutritionInfo.cholesterol.round()}mg', '${_calcDv(nutritionInfo.cholesterol, 300)}%', isBold: true),
                    _buildNutrientRow('Sodium', '${nutritionInfo.sodiumMg.round()}mg', '${_calcDv(nutritionInfo.sodiumMg, 2300)}%', isBold: true),
                    _buildNutrientRow('Total Carbohydrate', '${nutritionInfo.totalCarbohydrate.toStringAsFixed(1)}g', '${_calcDv(nutritionInfo.totalCarbohydrate, 275)}%', isBold: true),
                    _buildNutrientRow('Dietary Fiber', '${nutritionInfo.dietaryFiber.toStringAsFixed(1)}g', '${_calcDv(nutritionInfo.dietaryFiber, 28)}%', indent: 16),
                    _buildNutrientRow('Total Sugars', '${nutritionInfo.sugarGrams.toStringAsFixed(1)}g', null, indent: 16),

                    const Divider(color: AppColors.charcoal, thickness: 5, height: 8),

                    // Protein
                    _buildNutrientRow('Protein', '${nutritionInfo.protein.toStringAsFixed(1)}g', null, isBold: true),

                    Container(height: 6, color: AppColors.charcoal, margin: const EdgeInsets.symmetric(vertical: 6)),

                    // Vitamins & Minerals
                    _buildNutrientRow('Vitamin D', '${nutritionInfo.vitaminD.toStringAsFixed(1)}mcg', '${_calcDv(nutritionInfo.vitaminD, 20)}%'),
                    _buildNutrientRow('Calcium', '${nutritionInfo.calciumMg.round()}mg', '${_calcDv(nutritionInfo.calciumMg, 1300)}%'),
                    _buildNutrientRow('Iron', '${nutritionInfo.ironMg.toStringAsFixed(1)}mg', '${_calcDv(nutritionInfo.ironMg, 18)}%'),
                    _buildNutrientRow('Potassium', '${nutritionInfo.potassiumMg.round()}mg', '${_calcDv(nutritionInfo.potassiumMg, 4700)}%'),
                    if (nutritionInfo.vitaminAMcg > 0)
                      _buildNutrientRow('Vitamin A', '${nutritionInfo.vitaminAMcg.round()}mcg', '${_calcDv(nutritionInfo.vitaminAMcg, 900)}%'),
                    if (nutritionInfo.vitaminCMg > 0)
                      _buildNutrientRow('Vitamin C', '${nutritionInfo.vitaminCMg.round()}mg', '${_calcDv(nutritionInfo.vitaminCMg, 90)}%'),

                    const Divider(color: AppColors.charcoal, thickness: 2, height: 12),

                    // Footnote
                    const Text(
                      '* The % Daily Value (DV) tells you how much a nutrient in a serving of food contributes to a daily diet. 2,000 calories a day is used for general nutrition advice.',
                      style: TextStyle(fontSize: 10, color: AppColors.charcoal),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientRow(String label, String value, String? percentage, {double indent = 0, bool isBold = false, bool isItalic = false}) {
    return Padding(
      padding: EdgeInsets.only(left: indent, top: 2, bottom: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isBold ? FontWeight.w900 : FontWeight.normal,
                    fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
                    color: AppColors.charcoal,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isBold ? FontWeight.w900 : FontWeight.normal,
                    color: AppColors.charcoal,
                  ),
                ),
              ],
            ),
          ),
          if (percentage != null)
            Text(
              percentage,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
        ],
      ),
    );
  }

  int _calcDv(double current, double dailyRecommended) {
    if (dailyRecommended <= 0) return 0;
    return ((current / dailyRecommended) * 100).round();
  }
}