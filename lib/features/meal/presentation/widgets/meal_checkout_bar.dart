import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/painters/zig_zag_underline_painter.dart';

class MealCheckoutBar extends StatelessWidget {

  final double originalPrice;
  final double? discountedPrice;
  final VoidCallback? onAddToCart;

  const new({
    super.key,
    required this.originalPrice,
    this.discountedPrice,
    this.onAddToCart,
  });


  @override
  Widget build(BuildContext context) {

    final discounted = discountedPrice;
    final hasDiscount = discounted != null;
    final finalPrice = hasDiscount ? discounted : originalPrice;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cream,
        border: Border.all(color: AppColors.outlineGrey),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 14, 20),
          child: Row(
            children: [
              //price
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  heightFactor: 1,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _price(finalPrice, hasDiscount),
                  ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              FilledButton(
                onPressed: onAddToCart,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.green,
                  foregroundColor: AppColors.cream,
                  fixedSize: const Size(165, 47),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text("Add To Cart"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _price(double finalPrice, bool hasDiscount) {

    return IntrinsicWidth(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasDiscount)
            Text(
              "EGP${originalPrice.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 12,
                height: 1,
                fontWeight: FontWeight.w600,
                color: AppColors.grey,
                decorationColor: AppColors.grey,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          CustomPaint(
            painter: const ZigZagUnderlinePainter(color: AppColors.green, strokeWidth: 3.4, amplitude: 1.7),
            child: Text(
              "EGP${finalPrice.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 24,
                height: 1.15,
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}