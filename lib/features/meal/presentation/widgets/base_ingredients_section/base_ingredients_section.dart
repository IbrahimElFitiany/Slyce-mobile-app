import 'package:flutter/material.dart';
import 'package:slyce/features/meal/domain/models/detailed_meal.dart';
import 'package:slyce/features/meal/presentation/widgets/base_ingredients_section/ingredient_row.dart';
import 'package:slyce/shared/app_colors.dart';

class BaseIngredientsSection extends StatelessWidget {
  final List<Ingredient> baseIngredients;
  final Map<String, double> ingredientAmounts;

  const new({
    super.key,
    required this.baseIngredients,
    required this.ingredientAmounts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        const Text(
          'Ingredients',
          style: TextStyle(
            fontSize: 19,
            letterSpacing: -0.15,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        Column(
          spacing: 12,
          children: [
            for (final ingredient in baseIngredients)
              IngredientRow(
                name: ingredient.name,
                imageUrl: ingredient.imgUrl,
                grams: ingredientAmounts[ingredient.id]!,
              ),
          ],
        ),
      ],
    );
  }
}