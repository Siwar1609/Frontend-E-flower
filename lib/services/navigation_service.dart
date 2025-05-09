import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = 
      GlobalKey<NavigatorState>();

  static Future<void> secureLogout() async {
    await navigatorKey.currentState?.pushNamedAndRemoveUntil(
      '/login', 
      (route) => false, // Supprime toute l'historique
    );
  }
}