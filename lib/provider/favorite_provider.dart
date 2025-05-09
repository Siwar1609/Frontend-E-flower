import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flowerapp/models/bouquet.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class FavoriteProvider extends ChangeNotifier {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<Bouquet> _favorite= [];

  List<Bouquet> get favorites =>_favorite;

  // Charger les favoris depuis Firestore
  Future<void> loadFavorites(String userId) async {
  final snapshot = await FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection('favorites')
      .get();

  final favorites = snapshot.docs.map((doc) {
    return Bouquet.fromFirestore(doc);
  }).toList();

  _favorite.clear();
  _favorite.addAll(favorites);
  notifyListeners();
}

Future<void> removeFavorite(Bouquet bouquet, String userId) async {
  try {
    // Suppression de Firestore
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(bouquet.id)
        .delete();

    // Suppression de la liste locale
    _favorite.removeWhere((item) => item.id == bouquet.id);
    
    // Notification obligatoire pour mettre à jour l'UI
    notifyListeners();
    
    print("Suppression réussie - ${bouquet.id}"); // Debug
  } catch (e) {
    print("Erreur de suppression: $e");
    throw e; // Propagez l'erreur pour l'afficher dans l'UI
  }
}
  
  // Ajouter/Supprimer un bouquet dans les favoris de l'utilisateur
  Future<void> toggleFavourite(Bouquet bouquet) async {
    final user = _auth.currentUser;
    if (user != null) {
      final bouquetRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .doc(bouquet.id);  // Assure-toi que chaque bouquet a un `id` unique

      if (_favorite.contains(bouquet)) {
        // Supprimer du favoris
        await bouquetRef.delete();
        _favorite.remove(bouquet);
      } else {
        // Ajouter au favoris
        await bouquetRef.set(bouquet.toJson());  // Assure-toi que `Bouquet` a une méthode `toJson`
        _favorite.add(bouquet);
      }
      notifyListeners();
    }
  }
  bool isExist(Bouquet bouquet) {
  final isExist= _favorite.contains(bouquet);
  return isExist;
  }
  static FavoriteProvider of(BuildContext context,{bool listen =true}){
    return Provider.of<FavoriteProvider>(context, listen:listen);
  }
}