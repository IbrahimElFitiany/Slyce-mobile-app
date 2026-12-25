import 'package:slyce/features/meal/domain/models/meal_portion.dart';
import 'package:slyce/features/meal/domain/models/nutrition_info.dart';

class Ingredient {

  final String id;
  final String name;
  final String imgUrl;

  new({
    required this.id, 
    required this.name, 
    required this.imgUrl
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) {

    return Ingredient(
      id: json['id'],
      name: json['name'],
      imgUrl: json['imgUrl'],
    );

  }
}

class ExtraOption {

  final String id;
  final String name;
  final String imgUrl;
  final double price;
  final NutritionInfo nutritionInfo;
  

  const new({
    required this.id,
    required this.name,
    required this.imgUrl,
    required this.nutritionInfo,
    required this.price,
  });
  
  factory ExtraOption.fromJson(Map<String, dynamic> json) {
    return ExtraOption(
      id: json['id'].toString(),
      name: json['name'] as String,
      imgUrl: json['imgUrl'] as String,
      nutritionInfo: NutritionInfo.fromJson(
        json['nutritionInfo'] as Map<String, dynamic>,
      ),
      price: (json['price'] as num).toDouble(),
    );
  }
}

class DetailedMeal {
  final String id;
  final String name;
  final String description;
  final String imgUrl;
  final List<MealPortion> portions;
  final List<Ingredient> baseIngredients;
  final List<ExtraOption> extras;
  final bool isFavourite;

  const new({
    required this.id,
    required this.name,
    required this.description,
    required this.imgUrl,
    required this.baseIngredients,
    required this.portions,
    required this.extras,
    required this.isFavourite,
  });

  factory DetailedMeal.fromJson(Map<String, dynamic> json) {

    return DetailedMeal(
      id: json['id'].toString(),
      name: json['name'],
      description: json['description'],
      imgUrl: json['imgUrl'],
      isFavourite: json['isFavourite'] ?? false,
      baseIngredients: (json['baseIngredients'] as List)
          .map((e) => Ingredient.fromJson(e))
          .toList(),
      portions: (json['sizes'] as List)
          .map((e) => MealPortion.fromJson(e))
          .toList(),
      extras: (json['extras'] as List? ?? [])
          .map((e) => ExtraOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}