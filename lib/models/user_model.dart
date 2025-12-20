class AppUser {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String address;
  final int userType; // 1 = User, 2 = Vendor
  final String? imageUrl;
  final DateTime createdAt;

  AppUser({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.userType,
    required this.createdAt,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "name": name,
      "email": email,
      "phone": phone,
      "address": address,
      "userType": userType,
      "imageUrl": imageUrl,
      "createdAt": createdAt.toIso8601String(),
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map["uid"],
      name: map["name"],
      email: map["email"],
      phone: map["phone"],
      address: map["address"],
      userType: map["userType"],
      imageUrl: map["imageUrl"],
      createdAt: DateTime.parse(map["createdAt"]),
    );
  }
}
