import 'package:cloud_firestore/cloud_firestore.dart';

class Flower {
  final String id;
  final String name;
  final String type;
  final String height;
  final String humidity;
  final String imageUrl;
  final double price;
  final String width;

  Flower({
    required this.id,
    required this.name,
    required this.type,
    required this.height,
    required this.humidity,
    required this.imageUrl,
    required this.price,
    required this.width,
  });

  factory Flower.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map;
    return Flower(
      id: doc.id,
      name: data['flowerName'] ?? '',
      type: data['flowerType'] ?? '',
      height: data['height'] ?? '',
      humidity: data['humidity'] ?? '',
      imageUrl: data['image'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      width: data['width'] ?? '',
    );
  }
}