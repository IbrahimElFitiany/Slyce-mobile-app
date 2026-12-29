import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/meal/data/repositories/meal_screen_repository.dart';
import 'package:slyce/features/meal/domain/models/detailed_meal.dart';


final detailedMealProvider = FutureProvider.family<DetailedMeal, String>((ref, mealId) async {

  final meal = ref.read(mealScreenRepositoryProvider).getDetailedMeal(mealId);
  return meal;
});