import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:slyce/features/meal/domain/models/detailed_meal.dart';
import 'package:slyce/shared/app_colors.dart';

class ExtraItem extends StatelessWidget {

  final ExtraOption extraOption;
  final bool isSelected;
  final VoidCallback onTap;

  const new({
    super.key,
    required this.extraOption,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final nutritionInfo = extraOption.nutritionInfo;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        children: [

          // Thumbnail with price badge
          Container(
            width: 50,
            height: 50,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.outlineGrey),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                CachedNetworkImage(
                  imageUrl: extraOption.imgUrl,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.60),
                    padding: const EdgeInsets.symmetric(
                      vertical: 1,
                      horizontal: 3,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '+${extraOption.price.toStringAsFixed(extraOption.price % 1 == 0 ? 0 : 2)} EGP',
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      
          const SizedBox(width: 10),
      
          // Name + kcal, macros
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // name + kcal
                Row(
                  spacing: 1,
                  children: [
                    Flexible(
                      child: Text(
                        extraOption.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: '(${nutritionInfo.calories.round()}',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                        children: const [
                          TextSpan(
                            text: 'kcal',
                            style: TextStyle(fontSize: 11),
                          ),
                          TextSpan(text: ')'),
                        ],
                      ),
                    ),
                  ],
                ),
                //macros
                Text(
                  '+${nutritionInfo.protein.round()}g Protein|+${nutritionInfo.totalFat.round()}g Fats|+${nutritionInfo.totalCarbohydrate.round()}g Carbs',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                    letterSpacing: -0.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
      
          const SizedBox(width: 30),
      
          // Toggle
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? AppColors.green : null,
              border: isSelected ? null : Border.all(color: AppColors.outlineGrey),
            ),
            child: isSelected ? const Icon(Icons.check, size: 18, color: AppColors.cream) : null,
          ),
        ],
      ),
    );
  }

}