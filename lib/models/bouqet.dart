import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Bouquet {
  final String id;
  final String name;
  final double price;
  final String type;
  final String? assetImagePath;
  final String height;
  final String humidity;
  final double stars;
  final String width;

  Bouquet({
    required this.id,
    required this.name,
    required this.price,
    required this.type,
    this.assetImagePath,
    required this.height,
    required this.humidity,
    required this.stars,
    required this.width,
  });

  factory Bouquet.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map;
    return Bouquet(
      id: doc.id,
      name: data['BouquetName'] ?? '',
      price: (data['BouquetPrice'] ?? 0).toDouble(),
      type: data['BouquetType'] ?? '',
      assetImagePath: data['assetImagePath'],
      height: data['height'] ?? '',
      humidity: data['humidity'] ?? '',
      stars: (data['stars'] ?? 0).toDouble(),
      width: data['width'] ?? '',
    );
  }
  // Méthode pour obtenir l'image à afficher
  Widget get displayImage {
    if (assetImagePath != null) {
      return Image.asset(assetImagePath!);
    } else {
      return Image.network(
        "no image veify",
        errorBuilder: (_, __, ___) => Icon(Icons.error),
      );
    }
  }
}