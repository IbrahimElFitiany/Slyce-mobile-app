import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/auth/data/repositories/auth_repository.dart';
import 'package:slyce/shared/auth/session_provider.dart';
import 'package:slyce/shared/storage/token_storage.dart';

final authBootstrapperProvider = FutureProvider<void>((ref) async {

  final sessionNotifier = ref.read(sessionProvider.notifier);

  try {
    final refreshToken = await ref.read(tokenStorageProvider).readRefresh();

    if (refreshToken == null || refreshToken.isEmpty) {
     sessionNotifier.clearSessionUser();
      return;
    }

    final currentUser = await ref.read(authRepositoryProvider).getCurrentUser();

    sessionNotifier.setSessionUser(
      SessionUser(
        id: currentUser.id,
        name: currentUser.name,
        profilePicture: currentUser.profilePicture,
      ),
    );

  }
  catch (_) {
    sessionNotifier.clearSessionUser();
  }
  
});