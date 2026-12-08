import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/auth/data/repositories/auth_repository.dart';
import 'package:slyce/shared/auth/session_provider.dart';
import 'package:slyce/shared/storage/on_boarding_storage.dart';

class LoginScreenController extends AsyncNotifier<void> {

  @override
  FutureOr<void> build() {}

  Future<void> skipLogin() async {
    debugPrint("skip button pressed");
    await ref.read(onboardingProvider.notifier).markAuthPromptSeen();
  }

  Future<void> onLogin({required String email, required String password}) async{
    
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final user = await ref.read(authRepositoryProvider).login(email: email, password: password);
      ref.read(sessionProvider.notifier).setSessionUser(
        SessionUser(
          id: user.id, 
          name: user.name,
          profilePicture: user.profilePicture
        )
      );
    });
  }
  
  void onGoogleSignIn(){
    debugPrint("no implementation yet");
  }

}

final loginScreenControllerProvider = AsyncNotifierProvider<LoginScreenController, void>(LoginScreenController.new);