import 'package:flowerapp/pages/cart_page.dart';
import 'package:flowerapp/pages/favorites_screen.dart';
// import 'package:flowerapp/pages/favorites_screen.dart';
import 'package:flowerapp/pages/home_page.dart';
import 'package:flowerapp/pages/user_profile_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    return Scaffold(
      //obx est observer pour changer page pour
      // element à obserber qui est selectedIndex
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected:
              (index) => controller.selectedIndex.value = index,
          destinations: [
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
