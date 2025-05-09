import 'package:firebase_core/firebase_core.dart';
import 'package:flowerapp/auth/login.dart';
import 'package:flowerapp/auth/register.dart';
import 'package:flowerapp/firebase_options.dart';
import 'package:flowerapp/navigation_menu.dart';
import 'package:flowerapp/pages/home_page.dart';
import 'package:flowerapp/pages/user_profile_page.dart';
import 'package:flowerapp/provider/cart_provider.dart';
import 'package:flowerapp/provider/favorite_provider.dart';
import 'package:flowerapp/services/firestore_service.dart';
import 'package:flowerapp/splash_screen.dart';
import 'package:flutter/material.dart';


import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => FirestoreService()),
        ChangeNotifierProvider(create: (_)=>FavoriteProvider()),
        ChangeNotifierProvider(create: (_)=>CartProvider())
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flower App',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/navigation': (context) => const NavigationMenu(),
        '/profile': (context) => const UserProfilePage(),


      },
    );
  }
}