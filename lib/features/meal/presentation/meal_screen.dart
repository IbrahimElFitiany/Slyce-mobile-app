import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';
import 'package:slyce/features/meal/presentation/providers/detailed_meal_provider.dart';
import 'package:slyce/features/meal/domain/models/meal_portion.dart';
import 'package:slyce/features/meal/presentation/widgets/base_ingredients_section/base_ingredients_section.dart';
import 'package:slyce/features/meal/presentation/widgets/extras_section/extras_section.dart';
import 'package:slyce/features/meal/presentation/widgets/meal_checkout_bar.dart';
import 'package:slyce/features/meal/domain/models/detailed_meal.dart';
import 'package:slyce/features/meal/presentation/widgets/NutritionVisualizerSection/nutrition_visualizer_section.dart';
import 'package:slyce/features/meal/presentation/widgets/counter.dart';
import 'package:slyce/features/meal/presentation/widgets/portions_section/portion_selection_section.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/error_messages.dart';
import 'package:slyce/shared/widgets/async_error_view.dart';
import 'package:slyce/shared/widgets/read_more_text.dart';

const double _expandedHeight = 350.0;
const double _toolbarHeight = 60.0;

class MealScreen extends ConsumerStatefulWidget {

  final String mealId;

  const new({ super.key, required this.mealId });

  @override
  ConsumerState<MealScreen> createState() => _MealScreenState();
}

class _MealScreenState extends ConsumerState<MealScreen> {
  
  // Business state
  MealPortion? _selectedPortion;
  int _quantity = 1;
  final Set<ExtraOption> _selectedExtras = {};

  void _toggleExtra(ExtraOption extra) {
    setState(() {
      if (!_selectedExtras.add(extra)) {
        _selectedExtras.remove(extra);
      }
    });
  }

  void onShare(){
    final url = 'https://slyce.app/meals/${widget.mealId}';
    SharePlus.instance.share(ShareParams(text: url));
  }

  @override
  Widget build(BuildContext context) {
    
    final mealAsync = ref.watch(detailedMealProvider(widget.mealId));

    return mealAsync.when(
      loading: () => const _MealScreenSkeleton(),
      error: (error, stackTrace) {
        return Scaffold(
          body: Center(
            child: AsyncErrorView(
              message: networkErrorMessage(error),
              onRetry: () => ref.refresh(detailedMealProvider(widget.mealId)),
            ),
          ),
        );
      },
      data: (meal) {
        
        _selectedPortion ??= meal.portions.isNotEmpty ? meal.portions.first : null;

        final totalNutrition = _selectedExtras.fold(_selectedPortion!.nutritionInfo, (prev, extra) => prev + extra.nutritionInfo);
        
        final totalOriginalPrice = _selectedExtras.fold(_selectedPortion!.originalPrice, (prev, extra) => prev + extra.price) * _quantity;
        double? totalDiscountedPrice;

        if (_selectedPortion!.hasDiscount()){
          totalDiscountedPrice = _selectedExtras.fold(_selectedPortion!.discountedPrice!, (prev, extra) => prev + extra.price) * _quantity;
        }
        
        //TODO: Replace with custom refresh indicaator
        return RefreshIndicator(
          onRefresh: () => ref.refresh(detailedMealProvider(widget.mealId).future),
          color: AppColors.green,
          backgroundColor: AppColors.cream,
          strokeWidth: 2,
          child: Scaffold(
            backgroundColor: AppColors.cream,
            body: CustomScrollView(
              slivers: [

                // Image, title sheet, leading and actions
                SliverLayoutBuilder(
                  
                  builder: (context, constraints) {
                    
                    final t = (constraints.scrollOffset /(_expandedHeight - _toolbarHeight)).clamp(0.0, 1.0);

                    return SliverAppBar(
                      
                      backgroundColor: AppColors.cream,
                      surfaceTintColor: Colors.transparent,
                      
                      shadowColor: Colors.grey.shade100,
                      scrolledUnderElevation: 2,
                      pinned: true,
                      
                      expandedHeight: _expandedHeight,
                      toolbarHeight: _toolbarHeight,

                      leadingWidth: 56,
                      leading: _circleButton(
                        icon: Icons.arrow_back,
                        iconSize: 22,
                        onPressed: () => context.canPop() ? context.pop() : context.go('/'),
                      ),
                      
                      titleSpacing: 8,
                      title: Opacity(
                        opacity: t,
                        child:  Text(
                          meal.name,
                          style: const TextStyle(
                            color: AppColors.charcoal,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      actions: [
                        _circleButton(
                          icon: meal.isFavourite
                              ? Icons.favorite_rounded
                              : Icons.favorite_outline_rounded,
                          iconColor: meal.isFavourite ? Colors.redAccent : AppColors.charcoal,
                          onPressed: () {
                            //TODO: On add to fav
                          },
                        ),
                        const SizedBox(width: 8),
                        _circleButton(
                          icon: Icons.share_outlined,
                          onPressed: onShare
                        ),
                        const SizedBox(width: 12),
                      ],


                      //Image + meal name
                      flexibleSpace: Stack(
                        fit: StackFit.expand,
                        children: [
                          FlexibleSpaceBar(
                            collapseMode: CollapseMode.pin,
                            background: Stack(
                              fit: StackFit.expand,
                              children: [
                          
                                CachedNetworkImage(
                                    imageUrl: meal.imgUrl.isNotEmpty
                                    ? meal.imgUrl
                                    : 'https://via.placeholder.com/1080x600?text=Loading...',
                                  fit: BoxFit.cover,
                                  errorWidget: (context, error, stackTrace) {
                                    return Container(
                                      color: AppColors.cream,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  },
                                ),
                          
                                //name
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: -1,
                                  child: Container(
                                    padding: const EdgeInsets.fromLTRB(10,20,10,8),
                                    decoration: const BoxDecoration(
                                      color: AppColors.cream,
                                      borderRadius: BorderRadius.vertical( top: Radius.circular(30)),
                                    ),
                                    child: Text(
                                      meal.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 25,
                                        height: 1.1,
                                        letterSpacing: -0.5,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.charcoal,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),     
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            height: MediaQuery.paddingOf(context).top + _toolbarHeight,
                            child: IgnorePointer(
                              child: ColoredBox(
                                color: AppColors.cream.withValues(alpha: t),
                              ),
                            ),
                          ),
                        ]
                      ),
                    );
                  }
                ),

                // Sheet content
                SliverToBoxAdapter(
                  child: Container(
                    color: AppColors.cream,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Description + qty counter
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 17,
                          children: [
                            Flexible(
                              child: ReadMoreText(text: meal.description),
                            ),
                            Align(
                              alignment: AlignmentGeometry.topRight,
                              child: Counter(
                                value: _quantity,
                                onChanged: (int value) {
                                  setState(() => _quantity = value);
                                },
                              ),
                            ),
                          ],
                        ),
                        PortionSelectionSection(
                          portions: meal.portions.toSet(),
                          selectedPortion: _selectedPortion!,
                          onChange: (MealPortion portion) => setState(() => _selectedPortion = portion),
                        ),
                        NutritionVisualizerSection(nutritionInfo: totalNutrition),
                        ExtrasSection(
                          allExtras: meal.extras,
                          selectedExtras: _selectedExtras,
                          onToggleExtra: _toggleExtra,
                        ),
                        BaseIngredientsSection(
                          baseIngredients: meal.baseIngredients,
                          ingredientAmounts: _selectedPortion!.ingredientAmounts,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            bottomNavigationBar: MealCheckoutBar(
              originalPrice: totalOriginalPrice,
              discountedPrice: totalDiscountedPrice,
              onAddToCart: () {},
            ),
          ),
        );
      },
    );
  }
}

Widget _circleButton({
  required IconData icon,
  required VoidCallback onPressed,
  Color iconColor = AppColors.charcoal,
  double size = 40,
  double iconSize = 20,
}) {
  return Center(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.cream,
        border: Border.all(color: AppColors.outlineGrey.withValues(alpha: 0.7)),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        iconSize: iconSize,
        icon: Icon(icon, color: iconColor),
        onPressed: onPressed,
      ),
    ),
  );
}


class _MealScreenSkeleton extends StatelessWidget {

  const new();

  static const Color _baseColor = Color(0xFFE6E2D8);
  static const Color _highlightColor = Color(0xFFF3F0E8);

  Widget _bone({
    double? width,
    required double height,
    double borderRadius = 8,
  }) {
    return Shimmer.fromColors(
      baseColor: _baseColor,
      highlightColor: _highlightColor,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: _baseColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: CustomScrollView(
        physics: const NeverScrollableScrollPhysics(),
        slivers: [
          // Matching SliverAppBar
          SliverAppBar(
            pinned: true,
            expandedHeight: _expandedHeight,
            toolbarHeight: _toolbarHeight,
            backgroundColor: AppColors.cream,
            surfaceTintColor: Colors.transparent,
            leadingWidth: 56,
            leading: _circleButton(
              icon: Icons.arrow_back,
              iconSize: 22,
              onPressed: () => context.canPop() ? context.pop() : context.go('/'),
            ),
            actions: [
              _circleButton(icon: Icons.favorite_outline_rounded, onPressed: () {}),
              const SizedBox(width: 8),
              _circleButton(icon: Icons.share_outlined, onPressed: () {}),
              const SizedBox(width: 12),
            ],
            flexibleSpace: Stack(
              fit: StackFit.expand,
              children: [
                // Image placeholder
                _bone(height: _expandedHeight, borderRadius: 0),

                // Rounded sheet with a name placeholder
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -1,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(10, 20, 10, 8),
                    decoration: const BoxDecoration(
                      color: AppColors.cream,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: _bone(width: 200, height: 27),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Sheet body placeholders
          SliverToBoxAdapter(
            child: Container(
              color: AppColors.cream,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description lines + counter pill
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _bone(height: 13),
                            const SizedBox(height: 6),
                            _bone(height: 13),
                            const SizedBox(height: 6),
                            _bone(width: 150, height: 13),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      _bone(width: 95, height: 36, borderRadius: 18),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // "Pick your portion" section
                  _bone(width: 155, height: 20),
                  const SizedBox(height: 10),
                  Row(
                    spacing: 8,
                    children: [
                      _bone(width: 85, height: 38, borderRadius: 12),
                      _bone(width: 85, height: 38, borderRadius: 12),
                      _bone(width: 85, height: 38, borderRadius: 12),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // "Nutrition Info" section
                  _bone(width: 130, height: 20),
                  const SizedBox(height: 10),
                  _bone(height: 75, borderRadius: 16),
                  const SizedBox(height: 24),

                  // "Add Extras" section
                  _bone(width: 110, height: 20),
                  const SizedBox(height: 10),
                  Column(
                    spacing: 10,
                    children: List.generate(
                      2,
                      (_) => _bone(height: 64, borderRadius: 14),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // "Ingredients" section
                  _bone(width: 115, height: 20),
                  const SizedBox(height: 10),
                  Column(
                    spacing: 12,
                    children: List.generate(
                      3,
                      (_) => Row(
                        children: [
                          _bone(width: 50, height: 50, borderRadius: 14),
                          const SizedBox(width: 12),
                          _bone(width: 130, height: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Matching bottom bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        decoration: BoxDecoration(
          color: AppColors.cream,
          border: Border(
            top: BorderSide(color: Colors.grey.shade300, width: 1.0),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bone(width: 75, height: 12),
                const SizedBox(height: 6),
                _bone(width: 95, height: 22),
              ],
            ),
            _bone(width: 155, height: 52, borderRadius: 30),
          ],
        ),
      ),
    );
  }
}