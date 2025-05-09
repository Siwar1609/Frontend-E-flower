import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Bouquet {
  final String id;
  final String name;
  final double price;
  final String categorie;
  final String? assetImagePath;
  final String height;
  final String humidity;
  final double  stars;
  final String width;
  final bool isFavorite;
  final int quantity;

  Bouquet({
    required this.id,
    required this.name,
    required this.price,
    required this.categorie,
    this.assetImagePath,
    required this.height,
    required this.humidity,
    required this.stars,
    required this.width,
    this.isFavorite = false,
    required this.quantity,
  });

  factory Bouquet.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map;
    return Bouquet(
      id: doc.id,
      name: data['BouquetName'] ?? '',
      price: (data['BouquetPrice'] ?? 0).toDouble(),
      categorie: data['categorie'] ?? '',
      assetImagePath: data['assetImagePath'],
      height: data['height'] ?? '',
      humidity: data['humidity'] ?? '',
      stars: _parseDouble(data['stars']),
      width: data['width'] ?? '',
      isFavorite: data['isFavorite'] ?? false,
      quantity: int.tryParse(data['quantity']?.toString() ?? '') ?? 0,
    );
  }
  static double _parseDouble(dynamic value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}
  // Nouvelle méthode copyWith()
  Bouquet copyWith({
    String? id,
    String? name,
    double? price,
    String? categorie,
    String? assetImagePath,
    String? height,
    String? humidity,
    double? stars,
    String? width,
    bool? isFavorite,
    int? quantity,
  }) {
    return Bouquet(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      categorie: categorie ?? this.categorie,
      assetImagePath: assetImagePath ?? this.assetImagePath,
      height: height ?? this.height,
      humidity: humidity ?? this.humidity,
      stars: stars ?? this.stars,
      width: width ?? this.width,
      isFavorite: isFavorite ?? this.isFavorite,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Bouquet && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  Map<String, dynamic> toJson() {
    return {
      'BouquetName': name,
      'BouquetPrice': price,
      'categorie': categorie,
      'assetImagePath': assetImagePath,
      'height': height,
      'humidity': humidity,
      'stars': stars,
      'width': width,
      'isFavorite': isFavorite,
      'quantity': quantity,
    };
  }

  Widget get displayImage {
    if (assetImagePath != null) {
      return Image.asset(assetImagePath!);
    } else {
      return Image.network(
        "no image available",
        errorBuilder: (_, __, ___) => Icon(Icons.error),
      );
    }
  }

  Map<String, dynamic> toFirestore() {
    return toJson(); // Utilise la méthode existante toJson()
  }
}