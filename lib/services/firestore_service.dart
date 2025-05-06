import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flowerapp/models/bouquet.dart';
import 'package:flowerapp/models/flower.dart';


class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Récupérer tous les bouquets
  Stream<List<Bouquet>> getBouquets() {
    return _db.collection('Bouquet').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Bouquet.fromFirestore(doc)).toList());
  }

  // Récupérer toutes les fleurs
  Stream<List<Flower>> getFlowers() {
    return _db.collection('Fleur').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Flower.fromFirestore(doc)).toList());
  }
  
}
