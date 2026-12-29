import 'package:flutter/material.dart';
import 'package:slyce/features/meal/domain/models/meal_portion.dart';
import 'package:slyce/features/meal/presentation/widgets/portions_section/portion_button.dart';
import 'package:slyce/shared/app_colors.dart';

class PortionSelectionSection extends StatelessWidget {

  final Set<MealPortion> portions;
  final MealPortion selectedPortion;
  final void Function(MealPortion portion) onChange;

  const new({
    super.key, 
    required this.portions,
    required this.selectedPortion,
    required this.onChange
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: [
        const Text(
          "Pick your portion",
          style: TextStyle(
            fontSize: 19,
            letterSpacing: -0.15,
            fontWeight: FontWeight.bold,
            color: AppColors.charcoal,
          ),
        ),
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: portions.map((portion) {
            return PortionButton(
              portion: portion,
              isSelected: portion.id == selectedPortion.id,
              onSelect: onChange
            );
          }).toList(),
        ),
      ],
    );
  }
}