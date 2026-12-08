import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden in ProviderScope');
});

class OnboardingNotifier extends Notifier<bool> {

  static const _keySeenAuth = 'has_seen_auth_prompt';
  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  @override
  bool build() => _prefs.getBool(_keySeenAuth) ?? false;
  

  Future<void> markAuthPromptSeen() async {
    await _prefs.setBool(_keySeenAuth, true);
    state = true;
  }
}

final onboardingProvider = NotifierProvider<OnboardingNotifier, bool>(
  OnboardingNotifier.new,
);