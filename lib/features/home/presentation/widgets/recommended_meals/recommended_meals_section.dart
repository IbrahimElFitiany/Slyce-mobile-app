import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:slyce/features/home/domain/models/recommended_meal.dart';
import 'package:slyce/features/home/presentation/providers/recommended_meals_provider.dart';
import 'package:slyce/features/home/presentation/widgets/recommended_meals/recommended_meal_card.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/error_messages.dart';
import 'package:slyce/shared/widgets/async_error_view.dart';

class RecommendedMealsSection extends ConsumerWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    Future<void> handleFavoriteClick(RecommendedMeal meal) async {
      try {
        await ref.read(recommendedMealsProvider.notifier).toggleFavorite(meal.id);
      } catch (_) {
        //TODO: handle snackbar or smth
      }
    }

    final recommendedMealsAsync = ref.watch(recommendedMealsProvider);

    return recommendedMealsAsync.when(
      loading: () => const _RecommendedMealsSkeleton(),
      error: (error, _) => AsyncErrorView(
        message: networkErrorMessage(error),
        backgroundColor: AppColors.cream,
        onRetry: () => ref.invalidate(recommendedMealsProvider)
      ),
      data: (recommendedMeals) {

        if (recommendedMeals.isEmpty) return const _NoRecommendedMeals();
        
        return Column (
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            // Title with horizontal padding
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "Recommended meals for your plan:",
                maxLines: 1,
                style: TextStyle(
                  letterSpacing: -0.3,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: AppColors.charcoal
                ),
              ),
            ),
          
            //slider
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: recommendedMeals.map((meal) => RecommendedMealCard(
                  meal: meal,
                  onFavorite: () => handleFavoriteClick(meal),
                  onTap: () => context.push('/meals/${meal.id}')
                )).toList(),
              ),
            ),
          ],
        );
      }
    );
  }
}

class _RecommendedMealsSkeleton extends StatelessWidget {

  const new();

  @override
  Widget build(BuildContext context) {

    final baseColor = AppColors.outlineGrey.withValues(alpha: 0.35);
    final highlightColor = AppColors.outlineGrey.withValues(alpha: 0.12);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Shimmer.fromColors(
            baseColor: baseColor,
            highlightColor: highlightColor,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: List.generate(
                3,
                (_) => Container(
                  width: 166,
                  height: 250,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AspectRatio(
                        aspectRatio: 1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(22)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Container(
                        width: 120,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 58,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          Container(
                            width: 48,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NoRecommendedMeals extends StatelessWidget {
  
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column (
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          // Title with horizontal padding
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Recommended meals for your plan:",
              maxLines: 1,
              style: TextStyle(
                letterSpacing: -0.3,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: AppColors.charcoal
              ),
            ),
          ),
         
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cream,
              border: Border.all(color: AppColors.outlineGrey),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                const Text(
                  'No recommendations right now',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.charcoal,
                  ),
                ),
                const Text(
                  'Try adding more meal preferences or switching your delivery location.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      )
    );
  }
}