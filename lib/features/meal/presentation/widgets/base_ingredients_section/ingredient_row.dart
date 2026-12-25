import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class IngredientRow extends StatelessWidget {

  final String name;
  final String? imageUrl;
  final double grams;

  const new({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.grams,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        Row(
          spacing: 10,
          children: [
            Container(
              width: 50,
              height: 50,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineGrey),
              ),
              child: imageUrl == null
              ? const Icon(Icons.restaurant, color: AppColors.grey)
              : CachedNetworkImage(
                  imageUrl: imageUrl!,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) =>
                      const Icon(Icons.restaurant, color: AppColors.grey),
                ),
            ),
            Text(
              name, 
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15, 
                fontWeight: FontWeight.w600
              )
            ),
          ],
        ),


        Text(
          "${grams.round()} g",
          style: TextStyle(
            fontSize: 15, 
            color: AppColors.grey,
            letterSpacing: -0.3,
            fontWeight: FontWeight.w600
          ),
        ),
      ],
    );
  }
}