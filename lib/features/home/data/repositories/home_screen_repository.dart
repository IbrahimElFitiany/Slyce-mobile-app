import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/domain/models/address.dart';
import 'package:slyce/features/home/domain/models/category.dart';
import 'package:slyce/features/home/domain/models/recommended_meal.dart';
import 'package:slyce/features/home/domain/models/promotion.dart';
import 'package:slyce/features/home/domain/models/top_rated_restaurant.dart';
import 'package:slyce/shared/api_client.dart';

class HomeScreenRepository {

  final Dio _apiClient;

  new ({required this._apiClient}); 

  Future<List<RecommendedMeal>> getRecommendedMeals() async {
    final res = await _apiClient.get<List<dynamic>>('/meals/recommended');
    final items = res.data ?? const [];
    return items
      .map((item) => RecommendedMeal.fromJson(item as Map<String, dynamic>))
      .toList();
  }

  Future<List<Category>> getCategories() async {
    final res = await _apiClient.get<List<dynamic>>('/categories');
    final items = res.data ?? const [];
    return items
        .map((c) => Category.fromJson(c as Map<String, dynamic>))
        .toList();
  }

  Future<List<Promotion>> getPromotions() async {
    final res = await _apiClient.get<List<dynamic>>('/promotions');
    final items = res.data ?? const [];
    return items
        .map((item) => Promotion.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Address>> getUserAddresses() async {
    final res = await _apiClient.get<List<dynamic>>('/addresses');
    final items = res.data ?? const [];
    return items
      .map((address) => Address.fromJson(address as Map<String, dynamic>))
      .toList();
  }

  Future<void> addFavorite(String mealId) async {

    await _apiClient.put('/me/favorite-meals/$mealId');

  }

  Future<void> removeFavorite(String mealId) async {
    await _apiClient.delete('/me/favorite-meals/$mealId');
  }

  Future<List<TopRatedRestaurant>> getTopRatedRestaurants() async {
    final res = await _apiClient.get<List<dynamic>>('/restaurants/top-rated');
    final items = res.data ?? const [];
    return items.map((item) => TopRatedRestaurant.fromJson(item as Map<String, dynamic>)).toList();
  }

}

final homeScreenRepositoryProvider = Provider<HomeScreenRepository>((ref) {
  final dio = ref.watch(apiClientProvider);
  return HomeScreenRepository(apiClient: dio);
});
