class UserDM{
  static String collectionName = 'users';
  static UserDM? currentUser;
  String name;
  String email;
  String id;
  String? imageUrl;
  UserDM({required this.name, required this.email , required this.id,this.imageUrl,});

  factory UserDM.fromJson(Map<String, dynamic> json) {
    //استخدمت فاكتورى عشان مايعملش كائن كلل مرة 
    return UserDM(
      name: json['name'] as String,
      email: json['email'] as String,
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'id': id,
      'imageUrl': imageUrl,
    };
  }
}