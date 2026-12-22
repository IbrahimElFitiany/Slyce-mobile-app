class RecommendedMeal {

  final String id;
  final String imageUrl;
  final String title;
  final int kcal;
  final double originalPrice;
  final double? discountedPrice;
  final bool isFavourite;

  const new ({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.kcal,
    required this.originalPrice,
    required this.discountedPrice,
    required this.isFavourite
  });

  factory RecommendedMeal.fromJson(Map<String, dynamic> json) {
    return RecommendedMeal(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      title: json['title'] as String,
      kcal: json['kcal'] as int,
      discountedPrice: (json['discountedPrice'] as num?)?.toDouble(),
      originalPrice: (json['originalPrice'] as num).toDouble(),
      isFavourite: (json["isFavourite"] as bool)
    );

  }

  RecommendedMeal copyWith({
    String? id,
    String? imageUrl,
    String? title,
    int? kcal,
    double? originalPrice,
    double? discountedPrice,
    bool? isFavourite,
  }) {
    return RecommendedMeal(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      kcal: kcal ?? this.kcal,
      originalPrice: originalPrice ?? this.originalPrice,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }
}