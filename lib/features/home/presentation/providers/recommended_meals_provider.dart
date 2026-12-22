import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/data/repositories/home_screen_repository.dart';
import 'package:slyce/features/home/domain/models/recommended_meal.dart';

final recommendedMealsProvider = AsyncNotifierProvider<RecommendedMealsNotifier,List<RecommendedMeal>>(RecommendedMealsNotifier.new);

class RecommendedMealsNotifier extends AsyncNotifier<List<RecommendedMeal>> {

  @override
  FutureOr<List<RecommendedMeal>> build() {
    return ref.watch(homeScreenRepositoryProvider).getRecommendedMeals();
  }

  Future<void> toggleFavorite(String mealId) async {

    final currentRecommendedMeals = state.value;
    if (currentRecommendedMeals == null) return;

    final meal = currentRecommendedMeals.firstWhere((m) => m.id == mealId);
    final newValue = !meal.isFavourite;

    _setFavorite(mealId, newValue);

    try {
      final repo = ref.read(homeScreenRepositoryProvider);
      if (newValue) {
        await repo.addFavorite(mealId);

      } else {
        await repo.removeFavorite(mealId);
      }
    } catch (_) {
      _setFavorite(mealId, !newValue);
      rethrow;
    }
  }

  void _setFavorite(String mealId, bool value) {
    final list = state.value;
    if (list == null) return;
    state = AsyncData([
      for (final m in list)
        if (m.id == mealId) m.copyWith(isFavourite: value) else m,
    ]);
  }

}