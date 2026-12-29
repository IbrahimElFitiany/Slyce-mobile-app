import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/meal/domain/models/detailed_meal.dart';
import 'package:slyce/shared/api_client.dart';

class MealScreenRepository {

  final Dio _apiClient;

  new ({required this._apiClient}); 

  Future<DetailedMeal> getDetailedMeal(String mealId) async {
    final res = await _apiClient.get('/meals/$mealId');
    final data = res.data;

    return DetailedMeal.fromJson(data as Map<String, dynamic>);
  }
  
}

final mealScreenRepositoryProvider = Provider<MealScreenRepository>((ref) {
  final dio = ref.watch(apiClientProvider);
  return MealScreenRepository(apiClient: dio);
});
