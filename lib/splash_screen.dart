import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Image d'arrière-plan qui couvre tout l'écran
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/flower.jpg'), // Remplacez par votre image
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Cadre transparent au centre
          Center(
            child: Container(
              margin:EdgeInsets.only(left: 25,right: 25),
              padding: EdgeInsets.symmetric(vertical: 160),
              decoration: BoxDecoration(
                color: const Color.fromARGB(87, 255, 255, 255).withOpacity(0.5), // Transparence
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 30),
                    child:Text(
                    'Join us to find your favorite flowers',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(162, 48, 39, 39),
                    ),
                    textAlign: TextAlign.center,
                  
                  ),) ,
                  const SizedBox(height: 30),
                  // Boutons sur la même ligne
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/register');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 164, 170, 173),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 25, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'REGISTER',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color.fromARGB(255, 164, 170, 173)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'LOGIN',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 164, 170, 173),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}