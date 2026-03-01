// lib/models/livreur_model.dart
import 'commande_model.dart';

class LivreurModel {
  final int? id;
  final String nom;
  final String tel;
  final String email;
  final String? password;
  final String? location; // current GPS "lat,lng"
  final bool isAvailable;
  final List<CommandeModel> commandes;

  const LivreurModel({
    this.id,
    required this.nom,
    required this.tel,
    required this.email,
    this.password,
    this.location,
    this.isAvailable = true,
    this.commandes = const [],
  });

  LivreurModel copyWith({
    int? id,
    String? nom,
    String? tel,
    String? email,
    String? password,
    String? location,
    bool? isAvailable,
    List<CommandeModel>? commandes,
  }) {
    return LivreurModel(
      id:          id          ?? this.id,
      nom:         nom         ?? this.nom,
      tel:         tel         ?? this.tel,
      email:       email       ?? this.email,
      password:    password    ?? this.password,
      location:    location    ?? this.location,
      isAvailable: isAvailable ?? this.isAvailable,
      commandes:   commandes   ?? this.commandes,
    );
  }

  factory LivreurModel.fromJson(Map<String, dynamic> json) {
    return LivreurModel(
      id:          json['id'] as int?,
      nom:         json['nom'] as String? ?? '',
      tel:         json['tel'] as String? ?? '',
      email:       json['email'] as String? ?? '',
      password:    json['password'] as String?,
      location:    json['location'] as String?,
      isAvailable: json['is_available'] as bool? ?? true,
      commandes: (json['commandes'] as List<dynamic>?)
              ?.map((e) => CommandeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nom':          nom,
      'tel':          tel,
      'email':        email,
      if (password != null) 'password': password,
      if (location != null) 'location': location,
      'is_available': isAvailable,
    };
  }
}
