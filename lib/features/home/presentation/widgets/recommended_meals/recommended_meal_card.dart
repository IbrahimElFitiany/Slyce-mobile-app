import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:slyce/features/home/domain/models/recommended_meal.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/widgets/price.dart';

class RecommendedMealCard extends StatelessWidget {

  final RecommendedMeal meal;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  const new({
    super.key,
    required this.meal,
    required this.onFavorite,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 166,
        height: 245,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.outlineGrey),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            //picture and fav button
            Stack(
              clipBehavior: Clip.none,
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: CachedNetworkImage(
                      imageUrl:  meal.imageUrl,
                      fit: BoxFit.cover,
                      //TODO: Custom Placholder SVG
                      errorWidget: (_, _, _) => Container(
                        color: Color.fromARGB(255, 201, 201, 201),
                        child: const Icon(Icons.fastfood_outlined, size: 48, color: AppColors.grey,),
                      ),
                    ),
                  ),
                ),
                
                Positioned(
                  top: 8,
                  right: 8,
                  child: _FavButton(
                    size: 30,
                    color: AppColors.cream,
                    onTap: onFavorite,
                    isFavourite: meal.isFavourite,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 4),
      
            // Title
            Expanded(
              child: Text(
                meal.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  letterSpacing: -0.4,
                  color: AppColors.charcoal
                ),
              ),
            ),
            
            // calories + price
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // calories
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0,4,0,0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      spacing: 1.5,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/fire.svg',
                          width: 17,
                          height: 17,
                          colorFilter: ColorFilter.mode(AppColors.orange, BlendMode.srcIn) ,
                        ),
                        Text(
                          '${meal.kcal} kcal',
                          style: const TextStyle(
                            height: 1.1,
                            color: AppColors.charcoal,
                            fontSize: 12, 
                            fontWeight: FontWeight.bold
                          )
                        ),
                      ],
                    ),
                  ),
              
                  //Price
                  Align(
                    alignment: AlignmentGeometry.bottomRight,
                    child: Price(
                      originalPrice: meal.originalPrice,
                      discountedPrice: meal.discountedPrice,
                      currency: "EGP",
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 4),
      
          ],
        ),
      ),
    );
  }
}

class _FavButton extends StatelessWidget {

  final double size;
  final Color color;
  final bool isFavourite;
  final VoidCallback? onTap;

  const new({
    required this.size,
    required this.color,
    required this.isFavourite,
    this.onTap,
  });


  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size, 
          height: size, 
          child: Center(child: isFavourite ? Icon(Icons.favorite, size: 15, color: Colors.redAccent,) : Icon(Icons.favorite_border, size: 15))
        )
      ),
    );
  }
}