import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:slyce/shared/app_colors.dart';

class PromotionCard extends StatelessWidget {

  final String restaurantId;
  final String restaurantImgUrl;
  final String promotionImgUrl;

  const new({
    super.key,
    required this.restaurantId,
    required this.restaurantImgUrl,
    required this.promotionImgUrl,
  });

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [

        // promotion img
        CachedNetworkImage(
          imageUrl: promotionImgUrl,
          imageBuilder:(context, imageProvider) => Container(
            height: 128,
            width: 275,
            decoration: BoxDecoration(
              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
              borderRadius: BorderRadius.circular(12),
              border: Border.all( color: AppColors.outlineGrey,),
            ),
          ),
          placeholder: (context, url) => Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 130,
              width: 265,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all( color: AppColors.outlineGrey,),
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            height: 130,
            width: 265,
            decoration: BoxDecoration(
              color: AppColors.darkGreen,
              borderRadius: BorderRadius.circular(10),
              border: Border.all( color: AppColors.outlineGrey,),
            ),
          ),
        ),



        // restaurant_image_clickable
        Positioned(
          top: 9,
          left: 9,
          child: GestureDetector(

            child: CachedNetworkImage(
              imageUrl: restaurantImgUrl,
              imageBuilder: (context, imageProvider) => Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all( color: AppColors.outlineGrey,),
                ),
              ),
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: const Color(0xFFEBEBEB),
                highlightColor: const Color(0xFFF4F4F4),
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all( color: AppColors.outlineGrey,),
                  ),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all( color: AppColors.outlineGrey,),
                ),
                child: Icon(Icons.error_outline_outlined),
              ),
            ),
           
            onTap: () => context.push("/restaurants/$restaurantId")
          ),
        )

      ],
    );
  }
}