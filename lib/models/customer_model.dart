// lib/models/customer_model.dart
class CustomerModel {
  final int? id;
  final String nom;
  final String tel;
  final String email;
  final String? password;
  final String? location; // "lat,lng" or null until GPS setup

  const CustomerModel({
    this.id,
    required this.nom,
    required this.tel,
    required this.email,
    this.password,
    this.location,
  });

  bool get hasLocation => location != null && location!.isNotEmpty;

  CustomerModel copyWith({
    int? id,
    String? nom,
    String? tel,
    String? email,
    String? password,
    String? location,
  }) {
    return CustomerModel(
      id:       id       ?? this.id,
      nom:      nom      ?? this.nom,
      tel:      tel      ?? this.tel,
      email:    email    ?? this.email,
      password: password ?? this.password,
      location: location ?? this.location,
    );
  }

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id:       json['id'] as int?,
      nom:      json['nom'] as String? ?? '',
      tel:      json['tel'] as String? ?? '',
      email:    json['email'] as String? ?? '',
      password: json['password'] as String?,
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nom':      nom,
      'tel':      tel,
      'email':    email,
      if (password != null) 'password': password,
      if (location != null) 'location': location,
    };
  }

  @override
  String toString() =>
      'CustomerModel(id: $id, nom: $nom, tel: $tel, email: $email, location: $location)';
}
