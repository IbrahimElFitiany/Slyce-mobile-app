import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:slyce/features/home/domain/models/top_rated_restaurant.dart';
import 'package:slyce/shared/app_colors.dart';

class TopRatedRestaurantCard extends StatelessWidget {

  const new({
    super.key,
    required this.restaurant,
    this.onTap,
  });

  final TopRatedRestaurant restaurant;
  final VoidCallback? onTap;

  static const _ratingAmber = Color(0xFFF4B400);

  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 245,
        height: 165,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.cream,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.outlineGrey),
          ),
          child: Column(
            children: [
              //img
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: restaurant.coverImageUrl,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => Container(
                      color: const Color.fromARGB(255, 201, 201, 201),
                      child: const Icon(
                        Icons.restaurant_outlined,
                        size: 44,
                        color: AppColors.outlineGrey,
                      ),
                    ),
                  ),
                ),
              ),

              //info
              Padding(
                padding: const EdgeInsets.fromLTRB(8,6,8,9),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        // brand logo
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.outlineGrey, strokeAlign: BorderSide.strokeAlignOutside),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: CachedNetworkImage(
                            imageUrl: restaurant.logoUrl,
                            fit: BoxFit.cover,
                            errorWidget: (_, _, _) => ColoredBox(
                              color: const Color.fromARGB(255, 230, 230, 230),
                              child: const Icon(
                                Icons.storefront_outlined,
                                size: 22,
                                color: AppColors.outlineGrey,
                              ),
                            ),
                          ),
                        ),

                        //name
                        Text(
                          restaurant.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),

                    //rating
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: _ratingAmber,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, size: 10, color: Colors.black),
                          const SizedBox(width: 2),
                          Text(
                            restaurant.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}