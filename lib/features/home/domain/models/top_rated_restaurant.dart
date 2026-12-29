class TopRatedRestaurant {

  const new({
    required this.id,
    required this.name,
    required this.coverImageUrl,
    required this.logoUrl,
    required this.rating,
  });

  final String id;
  final String name;
  final String coverImageUrl;
  final String logoUrl;
  final double rating;

  factory TopRatedRestaurant.fromJson(Map<String, dynamic> json) {
    return TopRatedRestaurant(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '') as String,
      coverImageUrl:
          (json['coverImageUrl'] ?? json['cover_image_url'] ?? '') as String,
      logoUrl: (json['logoUrl'] ?? json['logo_url'] ?? '') as String,
      rating: ((json['rating'] ?? 0) as num).toDouble(),
    );
  }
}
