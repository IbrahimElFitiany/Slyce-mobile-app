import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/data/repositories/home_screen_repository.dart';
import 'package:slyce/features/home/domain/models/address.dart';

final addressesProvider = FutureProvider<List<Address>>((ref) {
  return ref.watch(homeScreenRepositoryProvider).getUserAddresses();
});