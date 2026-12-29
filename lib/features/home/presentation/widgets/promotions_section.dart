import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:slyce/features/home/presentation/providers/promotion_provider.dart';
import 'package:slyce/features/home/presentation/widgets/promotion_card.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/error_messages.dart';

class PromotionsSection extends ConsumerWidget {
  
  const new ({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final promotionsAsync = ref.watch(promotionsProvider);

    return promotionsAsync.when(
      loading: ( ) => const _PromotionsSectionSkeleton(),
      error: (error,_) => ErrorStateWidget(message: networkErrorMessage(error)),
      data:(promotions) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              for (final promotion in promotions)
                PromotionCard(
                  restaurantId: promotion.brandId,
                  restaurantImgUrl: promotion.brandImgUrl,
                  promotionImgUrl: promotion.promotionImgUrl,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _PromotionsSectionSkeleton extends StatelessWidget {
  const _PromotionsSectionSkeleton();

  @override
  Widget build(BuildContext context) {
    final baseColor = AppColors.outlineGrey.withValues(alpha: 0.35);
    final highlightColor = AppColors.outlineGrey.withValues(alpha: 0.12);

    return SingleChildScrollView(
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
            (_) => Stack(
              children: [
                Container(
                  height: 130,
                  width: 265,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                Positioned(
                  top: 9,
                  left: 9,
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ErrorStateWidget extends StatelessWidget {

  final String message;
  final VoidCallback? onRetry;

  const new({
    super.key,
    this.message = 'Something went wrong, please try again.',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        padding: EdgeInsets.all(9),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.outlineGrey),
          borderRadius: BorderRadius.circular(12)
        ),
      
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 48,
                color: AppColors.charcoal,
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try again'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}