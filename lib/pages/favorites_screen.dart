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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final provider = FavoriteProvider.of(context, listen: true);
    final finalList = provider.favorites;
    
    return Scaffold(
      backgroundColor: isDarkMode 
          ? theme.colorScheme.background 
          : const Color.fromARGB(11, 212, 208, 208),
      appBar: AppBar(
        backgroundColor: isDarkMode 
            ? theme.colorScheme.surface 
            : Colors.white,
        title: Text(
          "Favourite",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDarkMode 
                ? theme.colorScheme.onSurface 
                : Colors.black,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(
          color: isDarkMode 
              ? theme.colorScheme.onSurface 
              : Colors.black,
        ),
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
                          color: isDarkMode 
                              ? theme.colorScheme.surface 
                              : kFoamColor,
                          border: Border.all(
                            color: isDarkMode 
                                ? theme.colorScheme.onSurface.withOpacity(0.2)
                                : Colors.white,
                            width: 2.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: isDarkMode 
                                  ? Colors.black.withOpacity(0.1)
                                  : Colors.grey.withOpacity(0.1),
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              width: 85,
                              height: 85,
                              decoration: BoxDecoration(
                                color: isDarkMode 
                                    ? theme.colorScheme.surface.withOpacity(0.7)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 2,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Image(
                                image: favoriteItems.assetImagePath != null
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
                                    color: isDarkMode 
                                        ? theme.colorScheme.onSurface 
                                        : Colors.black,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  favoriteItems.categorie,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isDarkMode 
                                        ? theme.colorScheme.onSurface.withOpacity(0.6)
                                        : Colors.grey.shade400,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "\ ${favoriteItems.price} DT",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isDarkMode 
                                        ? Colors.white 
                                        : Colors.black,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 50,
                      right: 35,
                      child: GestureDetector(
                        onTap: () async {
                          try {
                            final userId =
                                FirebaseAuth.instance.currentUser!.uid;
                            await FavoriteProvider.of(
                              context,
                              listen: false,
                            ).removeFavorite(favoriteItems, userId);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Supprimé des favoris"),
                                backgroundColor: isDarkMode 
                                    ? theme.colorScheme.surface 
                                    : null,
                              ),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Erreur: ${e.toString()}"),
                                backgroundColor: isDarkMode 
                                    ? theme.colorScheme.errorContainer 
                                    : null,
                              ),
                            );
                          }
                        },
                        child: Icon(
                          Icons.delete, 
                          color: Colors.red,
                          size: 28,
                        ),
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