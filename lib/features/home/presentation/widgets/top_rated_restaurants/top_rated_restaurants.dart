import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:slyce/features/home/presentation/providers/top_rated_restaurants_provider.dart';
import 'package:slyce/features/home/presentation/widgets/top_rated_restaurants/top_rated_restaurant_card.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/error_messages.dart';
import 'package:slyce/shared/widgets/async_error_view.dart';

class TopRatedRestaurants extends ConsumerWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final topRatedRestaurantsAsync = ref.watch(topRatedRestaurantsProvider);

    return topRatedRestaurantsAsync.when(
      loading: () => const _TopRatedRestaurantsSkeleton(),
      error: (error, _) => AsyncErrorView(
        message: networkErrorMessage(error),
        onRetry: () => ref.invalidate(topRatedRestaurantsProvider),
      ),
      data: (restaurants) {

        if (restaurants.isEmpty) return const _NoTopRatedRestaurants();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Explore top rated restaurants:',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  letterSpacing: -0.3,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: AppColors.charcoal,
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: restaurants.map((r) => 
                  TopRatedRestaurantCard(
                    restaurant: r,
                    onTap: () => context.push("/restaurants/${r.id}")
                  )).toList()
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TopRatedRestaurantsSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final baseColor = AppColors.outlineGrey.withValues(alpha: 0.35);
    final highlightColor = AppColors.outlineGrey.withValues(alpha: 0.12);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'Explore top rated restaurants',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              letterSpacing: -0.3,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              height: 1.2,
              color: AppColors.charcoal,
            ),
          ),
        ),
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
                2,
                (_) => Container(
                  width: 312,
                  height: 196,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Column(
                    children: [
                      const Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(23),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                height: 14,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 48,
                              height: 22,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ],
                        ),
                      ),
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

class _NoTopRatedRestaurants extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Explore top rated restaurants',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                letterSpacing: -0.3,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: AppColors.charcoal,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.outlineGrey),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Text(
                  'No top-rated restaurants right now',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.charcoal,
                  ),
                ),
                Text(
                  'Try switching your delivery area or check back later.',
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
      ),
    );
  }
}
