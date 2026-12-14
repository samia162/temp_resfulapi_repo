import 'dart:convert';

class UserModel {
  String name;
  String email;
  String phone;
  String city;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? city,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      city: city ?? this.city,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'city': city,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    final nameMap = map['name'] as Map<String, dynamic>?;
    final first = nameMap?['firstname']?.toString() ?? '';
    final last = nameMap?['lastname']?.toString() ?? '';
    final fullName = '$first $last'.trim();

    final addressMap = map['address'] as Map<String, dynamic>?;
    final city = addressMap?['city']?.toString() ?? '';

    return UserModel(
      name: fullName,
      email: (map['email'] ?? '').toString(),
      phone: (map['phone'] ?? '').toString(),
      city: city,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'UserModel(name: $name, email: $email, phone: $phone, city: $city)';

  @override
  bool operator ==(covariant UserModel other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.email == email &&
        other.phone == phone &&
        other.city == city;
  }

  @override
  int get hashCode =>
      name.hashCode ^ email.hashCode ^ phone.hashCode ^ city.hashCode;
}
