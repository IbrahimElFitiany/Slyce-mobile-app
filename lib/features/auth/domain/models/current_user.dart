class CurrentUser {

  String id;
  String name;
  String profilePicture;
  
  new({
    required this.id,
    required this.name,
    required this.profilePicture,
  });

  factory CurrentUser.fromJson(Map<String, dynamic> json) {
    return CurrentUser(
      id: json['id'].toString(),
      name: (json['name']) as String,
      profilePicture: (json['avatarUrl']) as String
    );
  }

}