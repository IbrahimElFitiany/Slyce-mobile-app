import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/painters/zig_zag_underline_painter.dart';


//TODO: change currency type from string to a Currency obj

class Price extends StatelessWidget {

  final double originalPrice;
  final double? discountedPrice;
  final String currency;

  const new({
    super.key,
    required this.originalPrice,
    this.discountedPrice,
    required this.currency
  });

  @override
  Widget build(BuildContext context) {

    final hasDiscount = discountedPrice != null;
    final current = hasDiscount ? discountedPrice! : originalPrice;
    final totalCents = (current * 100).round();

    final whole = totalCents ~/ 100;
    final cents = totalCents % 100;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [

        if(hasDiscount) 
        Text(
          '$currency${originalPrice.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: AppColors.outlineGrey,
            decoration: TextDecoration.lineThrough,
            decorationColor: AppColors.outlineGrey,
          ),
        ),

        // Current price
        CustomPaint( 
          painter: hasDiscount ? const ZigZagUnderlinePainter(color: AppColors.green) : null,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [

              // Currency symbol
              Text(
                currency,
                style: const TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),

              // Whole number
              Text(
                whole.toString(),
                style: const TextStyle(
                  color: AppColors.charcoal,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  height: 1.0,
                ),
              ),

              // Superscript cents
              Transform.translate(
                offset: const Offset(0, -4),
                child: Text(
                  cents.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}