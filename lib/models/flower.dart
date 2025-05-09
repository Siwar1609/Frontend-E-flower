import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Flower {
  final String id;
  final String name;
  final String type;
  final String height;
  final String humidity;
  final String imageUrl;
  final double price;
  final String width;
  final int quantity;
  final bool isFavorite;

  Flower({
    required this.id,
    required this.name,
    required this.type,
    required this.height,
    required this.humidity,
    required this.imageUrl,
    required this.price,
    required this.width,
    this.quantity = 1,
    this.isFavorite = false,
  });

  // Conversion Firestore → Flower
  factory Flower.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Flower(
      id: doc.id,
      name: data['flowerName'] ?? 'Sans nom',
      type: data['flowerType'] ?? 'Type inconnu',
      height: data['height'] ?? 'N/D',
      humidity: data['humidity'] ?? 'N/D',
      imageUrl: data['image'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      width: data['width'] ?? 'N/D',
      quantity: (data['quantity'] ?? 1).toInt(),
      isFavorite: data['isFavorite'] ?? false,
    );
  }

  // Conversion Flower → Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'flowerName': name,
      'flowerType': type,
      'height': height,
      'humidity': humidity,
      'image': imageUrl,
      'price': price,
      'width': width,
      'quantity': quantity,
      'isFavorite': isFavorite,
    };
  }

  // Méthode pour les mises à jour immuables
  Flower copyWith({
    String? id,
    String? name,
    String? type,
    String? height,
    String? humidity,
    String? imageUrl,
    double? price,
    String? width,
    int? quantity,
    bool? isFavorite,
  }) {
    return Flower(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      height: height ?? this.height,
      humidity: humidity ?? this.humidity,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      width: width ?? this.width,
      quantity: quantity ?? this.quantity,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  // Affichage de l'image avec gestion des erreurs
  Widget get displayImage {
    if (imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: progress.cumulativeBytesLoaded / 
                    (progress.expectedTotalBytes ?? 1),
            ),
          );
        },
        errorBuilder: (_, __, ___) => const Icon(Icons.error),
      );
    }
    return const Icon(Icons.photo, size: 50);
  }

  // Conversion en JSON (identique à toFirestore dans ce cas)
  Map<String, dynamic> toJson() => toFirestore();

  // Comparaison d'objets
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Flower && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Flower($name, $price DT, Qty: $quantity)';
}