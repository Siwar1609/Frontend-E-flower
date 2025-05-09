import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flowerapp/models/bouquet.dart';

class CartProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  List<Bouquet> _items = [];
  List<Bouquet> get items => _items;
  double get total => _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  CartProvider() {
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        loadCart();
      } else {
        _items.clear();
        notifyListeners();
      }
    });
  }

  Future<void> loadCart() async {
    final user = _auth.currentUser;
    if (user == null) {
      _items.clear();
      notifyListeners();
      return;
    }
    
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('cart')
          .get();

      _items = snapshot.docs.map((doc) => Bouquet.fromFirestore(doc)).toList();
      notifyListeners();
    } catch (e) {
      print('Error loading cart: $e');
    }
  }

  Future<void> _saveCart() async {
    final user = _auth.currentUser;
    if (user == null) return;
    
    try {
      final batch = _firestore.batch();
      final cartRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('cart');

      // Clear existing items
      final existing = await cartRef.get();
      for (var doc in existing.docs) {
        batch.delete(doc.reference);
      }

      // Add current items
      for (var item in _items) {
        final docRef = cartRef.doc(item.id);
        batch.set(docRef, item.toFirestore());
      }

      await batch.commit();
    } catch (e) {
      print('Error saving cart: $e');
    }
  }

  Future<void> addItem(Bouquet bouquet) async {
    final index = _items.indexWhere((item) => item.id == bouquet.id);
    
    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + bouquet.quantity
      );
    } else {
      _items.add(bouquet);
    }
    
    await _saveCart();
    notifyListeners();
  }

  Future<void> updateItemQuantity(String id, int quantity) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(quantity: quantity);
      await _saveCart();
      notifyListeners();
    }
  }

  Future<void> removeItem(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _saveCart();
    notifyListeners();
  }

  Future<void> clearCart() async {
    _items.clear();
    await _saveCart();
    notifyListeners();
  }

  Future<void> confirmOrder(Map<String, dynamic>? deliveryInfo) async {
    final user = _auth.currentUser;
    if (user == null || _items.isEmpty) return;

    try {
      // Enregistrer la commande
      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('orders')
          .add({
            'items': _items.map((item) => item.toFirestore()).toList(),
            'total': total + 7, // Avec frais de livraison
            'deliveryInfo': deliveryInfo,
            'date': FieldValue.serverTimestamp(),
            'status': 'En préparation',
          });

      // Vider le panier
      await clearCart();
    } catch (e) {
      print('Error confirming order: $e');
      rethrow;
    }
  }
}