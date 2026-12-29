import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/presentation/providers/categories_provider.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class CategorySlider extends ConsumerWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final categories = ref.watch(categoriesProvider);

    return categories.when(
      loading: () => const _CategorySliderSkeleton(),
      error: (error, stackTrace) {
        debugPrint(error.toString());
        debugPrintStack(stackTrace: stackTrace);
        return Text("error");
      },
      data: (categories) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              spacing: 10,
              children: [
                for (final category in categories) ...[
                  Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.outlineGrey),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.network(
                            category.imgUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(category.categoryLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.charcoal,
                      ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    ); 
  }
}

class _CategorySliderSkeleton extends StatelessWidget {

  const new();

  @override
  Widget build(BuildContext context) {
    final baseColor = AppColors.outlineGrey.withValues(alpha: 0.35);
    final highlightColor = AppColors.outlineGrey.withValues(alpha: 0.12);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Row(
            spacing: 10,
            children: List.generate(
              6,
              (_) => Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 46,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}