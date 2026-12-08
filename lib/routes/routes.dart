import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:slyce/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:slyce/features/auth/presentation/screens/login_screen.dart';
import 'package:slyce/features/auth/presentation/screens/register_screen.dart';
import 'package:slyce/features/home/presentation/home_screen.dart';
import 'package:slyce/features/home/presentation/profile_screen.dart';
import 'package:slyce/features/meal/presentation/meal_screen.dart';
import 'package:slyce/features/restaurant/restaurant_screen.dart';
import 'package:slyce/shared/auth/session_provider.dart';
import 'package:slyce/shared/storage/on_boarding_storage.dart';
import 'package:slyce/shared/widgets/splash_screen.dart';


class RouterNotifier extends ChangeNotifier {
 
  new (Ref ref) {
    ref.listen(sessionProvider, (_, _) => notifyListeners());
    ref.listen(onboardingProvider, (_, _) => notifyListeners());
  }
}


final routerProvider = Provider<GoRouter>((ref) {

  final routerNotifier = RouterNotifier(ref);
  ref.onDispose(routerNotifier.dispose);

  return GoRouter(
    initialLocation: "/",
    redirect: (context, state) {

      final session = ref.read(sessionProvider);
      final sawLoginScreenBefore = ref.read(onboardingProvider);
      final isLoggedIn = session.isAuthenticated;
      final location = state.matchedLocation;


      if (session.isLoading) {
        return location == '/splash' ? null : "/splash";
      }

      if (location == '/splash') {
        if (isLoggedIn) return '/';
        return sawLoginScreenBefore ? '/' : '/sign-in';
      }


      final isAuthRoute =
          location == '/sign-in' ||
          location == '/register' ||
          location == '/forgot-password';

      if (isLoggedIn && isAuthRoute) return '/';
      
      if (!isLoggedIn && !sawLoginScreenBefore) {
        return isAuthRoute ? null : '/sign-in';
      }

      if (!isLoggedIn && sawLoginScreenBefore && location == '/sign-in') {
        return '/';
      }

      return null;
    },
    refreshListenable: routerNotifier,
    routes: [
      GoRoute(path: "/", builder: (context, state) => HomeScreen()),
      GoRoute(path: "/splash", builder: (context, state) => SplashScreen()),
      GoRoute(
        path: "/meals/:id",
        builder: (context, state) {
          final mealId = state.pathParameters['id']!;
          return MealScreen(mealId: mealId);
        },
      ),
      GoRoute(
        path: "/restaurant/:id",
        builder: (context, state) {
          final restaurant = state.pathParameters['id']!;
          return RestaurantScreen(restaurantId: restaurant);
        },
      ),
      GoRoute(path: "/sign-in", builder: (context, state) => LoginScreen()),
      GoRoute(path: "/forgot-password", builder: (context, state) => ForgotPasswordScreen() ),
      GoRoute(
        path: "/profile", 
        builder: (context, state) => ProfileScreen()
      ),
      GoRoute(path: "/register", builder: (context, state) => RegisterScreen()),
    ]
  );}

);