import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/data/repositories/home_screen_repository.dart';
import 'package:slyce/features/home/domain/models/top_rated_restaurant.dart';

final topRatedRestaurantsProvider = FutureProvider<List<TopRatedRestaurant>>((ref) {
  return ref.watch(homeScreenRepositoryProvider).getTopRatedRestaurants();
});