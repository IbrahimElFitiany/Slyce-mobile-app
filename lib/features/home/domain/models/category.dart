class Category {
  final String id;
  final String imgUrl;
  final String categoryLabel;

  const new ({
    required this.id,
    required this.imgUrl,
    required this.categoryLabel
  });

  factory Category.fromJson(Map<String, dynamic> json){

    return Category(
      id: json['id'] as String, 
      imgUrl: json['imgUrl'] as String, 
      categoryLabel: json['categoryLabel'] as String, 
    );
  }
}