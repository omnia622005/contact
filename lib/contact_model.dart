class Contact {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? imagePath;

  Contact({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.imagePath,
  });

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'imagePath': imagePath,
    };
  }
}
