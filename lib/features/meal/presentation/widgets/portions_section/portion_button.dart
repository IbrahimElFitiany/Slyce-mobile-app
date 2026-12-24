import 'package:flutter/material.dart';
import 'package:slyce/features/meal/domain/models/meal_portion.dart';
import 'package:slyce/shared/app_colors.dart';

class PortionButton extends StatelessWidget {
  
  final MealPortion portion;
  final bool isSelected;
  final void Function(MealPortion portion) onSelect;

  const new({
    super.key,
    required this.portion,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: const Size(0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        backgroundColor: isSelected
          ? AppColors.green
          : AppColors.cream,
        foregroundColor: isSelected
          ? AppColors.cream
          : AppColors.charcoal,
        side: BorderSide(
          color: isSelected
            ? AppColors.green
            : AppColors.outlineGrey,
          width: 1,
        ),
      ),
      onPressed: () => onSelect(portion),
      child: Text(
        portion.name,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}