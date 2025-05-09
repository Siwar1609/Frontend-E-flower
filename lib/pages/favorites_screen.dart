import 'package:firebase_auth/firebase_auth.dart';
import 'package:flowerapp/constants.dart';
import 'package:flowerapp/provider/favorite_provider.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() {
    return _FavouriteState();
  }
}

class _FavouriteState extends State<FavoriteScreen> {
  
   @override
  void initState() {
    super.initState();

    // Charger les favoris de l'utilisateur connecté
    Future.delayed(Duration.zero, () {

      final provider = FavoriteProvider.of(context, listen: false);
      final userId = FirebaseAuth.instance.currentUser!.uid; 
      provider.loadFavorites(userId); 
      
    });
  }

  Widget build(BuildContext context) {

    final provider = FavoriteProvider.of(context, listen: false);
    final finalList = provider.favorites;

    return Scaffold(
      backgroundColor: const Color.fromARGB(11, 212, 208, 208),
      appBar: AppBar(
        backgroundColor: Colors  .white,
        title: const Text(
          "Favourite",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: finalList.length,
              itemBuilder: (context, index) {
                final favoriteItems = finalList[index];
                return Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: kFoamColor,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              width: 85,
                              height: 85,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Image(
                                image:
                                    favoriteItems.assetImagePath != null
                                        ? AssetImage(
                                          favoriteItems.assetImagePath!,
                                        )
                                        : const AssetImage(
                                          'assets/placeholder.png',
                                        ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  favoriteItems.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  favoriteItems.categorie,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade400,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "\$ ${favoriteItems.price}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    //for delete button
                    Positioned(
                      top:50,
                      right: 35,
                      child: GestureDetector(
                          onTap: () {
                            finalList.removeAt(index);
                            setState(() {
                              
                            });
                          },
                          child: Icon(Icons.delete,color:Colors.red),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
} 




// class FavoriteScreen extends StatelessWidget {
//   const FavoriteScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<FavoriteProvider>(context);
//     final favorites = provider.favorites;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Favorites'),
//       ),
//       body: favorites.isEmpty
//           ? const Center(child: Text('No favorites yet'))
//           : GridView.builder(
//               padding: const EdgeInsets.all(16),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 0.7,
//               ),
//               itemCount: favorites.length,
//               itemBuilder: (context, index) {
//                 final bouquet = favorites[index];
//                 return BouquetCard(
//                   bouquet: bouquet,
//                   onTap: () {
//                     // Navigate to details
//                   },
//                 );
//               },
//             ),
//     );
//   }
// }