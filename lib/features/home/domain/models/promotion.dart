class Promotion {
  final String brandId;
  final String brandImgUrl;
  final String promotionImgUrl;

  const new({
    required this.brandId,
    required this.brandImgUrl,
    required this.promotionImgUrl,
  });

  factory Promotion.fromJson(Map<String, dynamic> json) {
    return Promotion(
      brandId: json['brandId'] as String,
      brandImgUrl: json['brandImgUrl'] as String,
      promotionImgUrl: json['promotionImgUrl'] as String,
    );
  }
}
