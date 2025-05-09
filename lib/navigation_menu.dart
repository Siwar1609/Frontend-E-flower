import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';
import 'dart:html' as html; 
import 'package:flowerapp/pages/cart_page.dart';
import 'package:flowerapp/pages/favorites_screen.dart';
import 'package:flowerapp/pages/home_page.dart';
import 'package:flowerapp/pages/user_profile_page.dart';

class NavigationMenu extends StatelessWidget {
  final int initialIndex;
  
  const NavigationMenu({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    
    // Initialise l'index avec la valeur passée en paramètre
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.selectedIndex.value = initialIndex;
    });

    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) {
            controller.selectedIndex.value = index;
            // Mise à jour de l'URL pour le web
            if (kIsWeb) {
              final routes = ['/navigation', '/favorie', '/cart', '/profile'];
              html.window.history.pushState(null, '', routes[index]);
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(CupertinoIcons.house_fill),
              label: 'home',
            ),
            NavigationDestination(
              icon: Icon(CupertinoIcons.heart_fill),
              label: 'favoris',
            ),
            NavigationDestination(
              icon: Icon(CupertinoIcons.cart_fill),
              label: 'My cart',
            ),
            NavigationDestination(
              icon: Icon(CupertinoIcons.person_fill),
              label: 'Account',
            ),
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const FavoriteScreen(),
    const CartPage(),
    const UserProfilePage(),
  ];
}