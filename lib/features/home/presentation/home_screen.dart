import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:slyce/features/home/presentation/providers/categories_provider.dart';
import 'package:slyce/features/home/presentation/providers/promotion_provider.dart';
import 'package:slyce/features/home/presentation/providers/recommended_meals_provider.dart';
import 'package:slyce/features/home/presentation/providers/top_rated_restaurants_provider.dart';
import 'package:slyce/features/home/presentation/widgets/home_header/home_header.dart';
import 'package:slyce/features/home/presentation/widgets/category_slider.dart';
import 'package:slyce/features/home/presentation/widgets/home_navigation_bar.dart';
import 'package:slyce/features/home/presentation/widgets/promotions_section.dart';
import 'package:slyce/features/home/presentation/widgets/recommended_meals/recommended_meals_section.dart';
import 'package:slyce/features/home/presentation/widgets/top_rated_restaurants/top_rated_restaurants.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/auth/session_provider.dart';

class HomeScreen extends ConsumerWidget {

  const new({super.key});

  Future<void> _onRefresh(WidgetRef ref) async {
  
    await Future.wait([
      ref.refresh(promotionsProvider.future),
      ref.refresh(categoriesProvider.future),
      ref.refresh(topRatedRestaurantsProvider.future),
      if (ref.read(sessionProvider).isAuthenticated)
        ref.refresh(recommendedMealsProvider.future),
    ]);

    await Future.delayed(const Duration(milliseconds: 600));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    bool isAuthenticated = ref.watch(sessionProvider).isAuthenticated;

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      extendBody: true,
      body: RefreshIndicator(
        onRefresh: () => _onRefresh(ref),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 15,
            children: 
            [
              HomeHeader(),  
              PromotionsSection(),
              CategorySlider(),
              isAuthenticated 
              ? const RecommendedMealsSection() 
              : const _LoginPrompt(),
              TopRatedRestaurants(),
              SizedBox(height: 100)       
            ]
          ),
        ),
      ),

      bottomNavigationBar: HomeNavigationBar()
    );
  }
}

class _LoginPrompt extends StatelessWidget{

  const new ();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineGrey )
        ),
        child: Row(
          children: [
            SizedBox(
              width: 250,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: 7,
                children: [
                  const Text(
                    'Unlock Slyce!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.charcoal,
                    ),
                  ),
                  const Text(
                    'Sign in to save your favorite meals, track orders, and get personalized picks.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.35,
                      color: AppColors.grey
                    ),
                  ),
                  FilledButton(
                    onPressed: () => context.push("/sign-in"),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.green,
                      foregroundColor: AppColors.cream,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    child: const Text( 'Sign In', style: TextStyle(fontWeight: FontWeight.w600))
                  ),
                ],
              ),
            ),
            

          ],
        ),
      ),
    );
  }}