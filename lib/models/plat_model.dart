// lib/models/plat_model.dart
class PlatModel {
  final int? id;
  final int idRestaurant;
  final int idCategorie;
  final String nom;
  final String? description;
  final double prix;
  final String? imageUrl;
  final bool isAvailable;

  const PlatModel({
    this.id,
    required this.idRestaurant,
    required this.idCategorie,
    required this.nom,
    this.description,
    required this.prix,
    this.imageUrl,
    this.isAvailable = true,
  });

  PlatModel copyWith({
    int? id,
    int? idRestaurant,
    int? idCategorie,
    String? nom,
    String? description,
    double? prix,
    String? imageUrl,
    bool? isAvailable,
  }) {
    return PlatModel(
      id:           id           ?? this.id,
      idRestaurant: idRestaurant ?? this.idRestaurant,
      idCategorie:  idCategorie  ?? this.idCategorie,
      nom:          nom          ?? this.nom,
      description:  description  ?? this.description,
      prix:         prix         ?? this.prix,
      imageUrl:     imageUrl     ?? this.imageUrl,
      isAvailable:  isAvailable  ?? this.isAvailable,
    );
  }

  factory PlatModel.fromJson(Map<String, dynamic> json) {
    return PlatModel(
      id:           json['id'] as int?,
      idRestaurant: json['id_restaurant'] as int? ?? 0,
      idCategorie:  json['id_categorie'] as int? ?? 0,
      nom:          json['nom'] as String? ?? '',
      description:  json['description'] as String?,
      prix:         (json['prix'] as num?)?.toDouble() ?? 0.0,
      imageUrl:     json['image_url'] as String?,
      isAvailable:  json['is_available'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'id_restaurant': idRestaurant,
      'id_categorie':  idCategorie,
      'nom':           nom,
      if (description != null) 'description': description,
      'prix':          prix,
      if (imageUrl != null) 'image_url': imageUrl,
      'is_available':  isAvailable,
    };
  }
}

// ── Category model ───────────────────────────────────────────
class CategorieModel {
  final int? id;
  final String nom;
  final String? emoji;
  final String? imageUrl;

  const CategorieModel({
    this.id,
    required this.nom,
    this.emoji,
    this.imageUrl,
  });

  factory CategorieModel.fromJson(Map<String, dynamic> json) {
    return CategorieModel(
      id:       json['id'] as int?,
      nom:      json['nom'] as String? ?? '',
      emoji:    json['emoji'] as String?,
      imageUrl: json['image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'nom': nom,
    if (emoji != null) 'emoji': emoji,
    if (imageUrl != null) 'image_url': imageUrl,
  };

  /// Default street-food categories shown on the home screen
  static List<CategorieModel> get defaults => [
    const CategorieModel(id: 1, nom: 'Tacos',     emoji: '🌮'),
    const CategorieModel(id: 2, nom: 'Mahjouba',  emoji: '🫓'),
    const CategorieModel(id: 3, nom: 'Karantika', emoji: '🥘'),
    const CategorieModel(id: 4, nom: 'Sandwich',  emoji: '🥪'),
    const CategorieModel(id: 5, nom: 'Burger',    emoji: '🍔'),
    const CategorieModel(id: 6, nom: 'Pizza',     emoji: '🍕'),
    const CategorieModel(id: 7, nom: 'Chawarma',  emoji: '🌯'),
    const CategorieModel(id: 8, nom: 'Boissons',  emoji: '🥤'),
    const CategorieModel(id: 9, nom: 'Desserts',  emoji: '🍰'),
    const CategorieModel(id: 10, nom: 'Divers',   emoji: '🍽️'),
  ];
}
