import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/data/repositories/home_screen_repository.dart';
import 'package:slyce/features/home/domain/models/promotion.dart';

final promotionsProvider = FutureProvider<List<Promotion>>((ref) {
  return ref.watch(homeScreenRepositoryProvider).getPromotions();
});