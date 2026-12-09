import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:slyce/features/auth/application/auth_bootstrap.dart';
import 'package:slyce/routes/routes.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/storage/on_boarding_storage.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env.development');
  final prefs = await SharedPreferences.getInstance();
  
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs)
      ],
      retry: (retryCount, error) => null,
      child: const MyApp(),
    )
  );
}

class MyApp extends ConsumerWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    ref.listen(authBootstrapperProvider, (_, _) {});

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.cream,
        colorScheme: ColorScheme.light(
          primary: AppColors.green,
          onPrimary: AppColors.charcoal,
          secondary: AppColors.darkGreen,
          surface: AppColors.charcoal,
          onSurface: AppColors.charcoal,
        ),
      ),
      routerConfig: ref.watch(routerProvider),
    );
  }
}