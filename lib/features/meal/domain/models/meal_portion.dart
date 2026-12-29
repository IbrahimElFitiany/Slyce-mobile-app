import 'package:slyce/features/meal/domain/models/nutrition_info.dart';

class MealPortion {

  final String id;
  final String name;
  final Map<String,double> ingredientAmounts;
  final NutritionInfo nutritionInfo;
  final double originalPrice;
  final double? discountedPrice;

  const new({
    required this.id,
    required this.name,
    required this.ingredientAmounts,
    required this.nutritionInfo,
    required this.originalPrice,
    this.discountedPrice,
  });

  factory MealPortion.fromJson(Map<String, dynamic> json) {

    return MealPortion(
      id: json['id'].toString(),
      name: json['name'],
      ingredientAmounts: {
        for (final item in (json['ingredientAmounts'] as List? ?? const []))
          (item as Map<String, dynamic>)['id'] as String:
          (item['amount'] as num).toDouble(),
      },
      nutritionInfo: NutritionInfo.fromJson(json['nutritionInfo']),
      originalPrice: (json['originalPrice'] as num).toDouble(),
      discountedPrice: (json['discountedPrice'] as num?)?.toDouble(),
    );
  }

  bool hasDiscount() => discountedPrice != null;
}