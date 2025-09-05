class ContactModel {
  final String name;
  final String email;
  final String phone;
  final String address;
  final String profileImage;

  ContactModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.profileImage,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'profileImageUrl': profileImage,
    };
  }
}
