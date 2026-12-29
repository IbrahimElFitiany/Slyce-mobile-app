import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/data/repositories/home_screen_repository.dart';
import 'package:slyce/features/home/domain/models/category.dart';

final categoriesProvider = FutureProvider<List<Category>>((ref) {
  return ref.watch(homeScreenRepositoryProvider).getCategories();
});
