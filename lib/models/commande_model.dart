// lib/models/commande_model.dart

enum CommandeStatus {
  pending,
  accepted,
  preparing,
  ready,
  pickedUp,
  delivered,
  cancelled,
}

extension CommandeStatusExt on CommandeStatus {
  String get label {
    switch (this) {
      case CommandeStatus.pending:   return 'En attente';
      case CommandeStatus.accepted:  return 'Acceptée';
      case CommandeStatus.preparing: return 'En préparation';
      case CommandeStatus.ready:     return 'Prête';
      case CommandeStatus.pickedUp:  return 'En livraison';
      case CommandeStatus.delivered: return 'Livrée';
      case CommandeStatus.cancelled: return 'Annulée';
    }
  }

  static CommandeStatus fromString(String s) {
    switch (s) {
      case 'accepted':  return CommandeStatus.accepted;
      case 'preparing': return CommandeStatus.preparing;
      case 'ready':     return CommandeStatus.ready;
      case 'picked_up': return CommandeStatus.pickedUp;
      case 'delivered': return CommandeStatus.delivered;
      case 'cancelled': return CommandeStatus.cancelled;
      default:          return CommandeStatus.pending;
    }
  }

  String get apiValue {
    switch (this) {
      case CommandeStatus.pending:   return 'pending';
      case CommandeStatus.accepted:  return 'accepted';
      case CommandeStatus.preparing: return 'preparing';
      case CommandeStatus.ready:     return 'ready';
      case CommandeStatus.pickedUp:  return 'picked_up';
      case CommandeStatus.delivered: return 'delivered';
      case CommandeStatus.cancelled: return 'cancelled';
    }
  }
}

class CommandeModel {
  final int? id;
  final int idCustomer;
  final int? idLivreur;
  final int idRestaurant;
  final CommandeStatus status;
  final DateTime? createdAt;

  // Denormalized contact/location snapshot
  final String telCustomer;
  final String? telLivreur;
  final String telRestaurant;
  final String locationCustomer;    // "lat,lng"
  final String adresseRestaurant;
  final double prixCommandeTotale;

  const CommandeModel({
    this.id,
    required this.idCustomer,
    this.idLivreur,
    required this.idRestaurant,
    this.status = CommandeStatus.pending,
    this.createdAt,
    required this.telCustomer,
    this.telLivreur,
    required this.telRestaurant,
    required this.locationCustomer,
    required this.adresseRestaurant,
    required this.prixCommandeTotale,
  });

  CommandeModel copyWith({
    int? id,
    int? idCustomer,
    int? idLivreur,
    int? idRestaurant,
    CommandeStatus? status,
    DateTime? createdAt,
    String? telCustomer,
    String? telLivreur,
    String? telRestaurant,
    String? locationCustomer,
    String? adresseRestaurant,
    double? prixCommandeTotale,
  }) {
    return CommandeModel(
      id:                 id                 ?? this.id,
      idCustomer:         idCustomer         ?? this.idCustomer,
      idLivreur:          idLivreur          ?? this.idLivreur,
      idRestaurant:       idRestaurant       ?? this.idRestaurant,
      status:             status             ?? this.status,
      createdAt:          createdAt          ?? this.createdAt,
      telCustomer:        telCustomer        ?? this.telCustomer,
      telLivreur:         telLivreur         ?? this.telLivreur,
      telRestaurant:      telRestaurant      ?? this.telRestaurant,
      locationCustomer:   locationCustomer   ?? this.locationCustomer,
      adresseRestaurant:  adresseRestaurant  ?? this.adresseRestaurant,
      prixCommandeTotale: prixCommandeTotale ?? this.prixCommandeTotale,
    );
  }

  factory CommandeModel.fromJson(Map<String, dynamic> json) {
    return CommandeModel(
      id:                 json['id'] as int?,
      idCustomer:         json['id_customer'] as int? ?? 0,
      idLivreur:          json['id_livreur'] as int?,
      idRestaurant:       json['id_restaurant'] as int? ?? 0,
      status:             CommandeStatusExt.fromString(
                            json['status'] as String? ?? 'pending'),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
      telCustomer:        json['tel_customer'] as String? ?? '',
      telLivreur:         json['tel_livreur'] as String?,
      telRestaurant:      json['tel_restaurant'] as String? ?? '',
      locationCustomer:   json['location_customer'] as String? ?? '',
      adresseRestaurant:  json['adresse_restaurant'] as String? ?? '',
      prixCommandeTotale: (json['prix_commande_totale'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'id_customer':          idCustomer,
      if (idLivreur != null) 'id_livreur': idLivreur,
      'id_restaurant':        idRestaurant,
      'status':               status.apiValue,
      'tel_customer':         telCustomer,
      if (telLivreur != null) 'tel_livreur': telLivreur,
      'tel_restaurant':       telRestaurant,
      'location_customer':    locationCustomer,
      'adresse_restaurant':   adresseRestaurant,
      'prix_commande_totale': prixCommandeTotale,
    };
  }
}
