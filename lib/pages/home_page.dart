import 'package:flowerapp/constants.dart';
import 'package:flowerapp/models/bouquet.dart';
import 'package:flowerapp/pages/flowertDetails.dart';
import 'package:flowerapp/services/firestore_service.dart';
import 'package:flowerapp/widgets/bouquet_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  static const String id = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  late FirestoreService _firestoreService;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _firestoreService = FirestoreService();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Bouquet> _filterBouquets(List<Bouquet> bouquets, String query) {
    if (query.isEmpty) return bouquets;

    return bouquets.where((bouquet) {
      return bouquet.name.toLowerCase().contains(query) ||
          bouquet.categorie.toLowerCase().contains(query);
      // bouquet.description?.toLowerCase().contains(query) == true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Flexible(
              flex: 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: Text(
                        'Let\'s find your perfect bouquet!',
                        textAlign: TextAlign.start,
                        style: GoogleFonts.poppins(
                          color:
                              isDarkMode
                                  ? theme.colorScheme.onSurfaceVariant
                                  : kDarkGreenColor,

                          fontSize: 32.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value.toLowerCase();
                      });
                    },
                    style: TextStyle(color: isDarkMode
                                ? theme.primaryColorDark
                                : Colors.black,),
                    cursorColor: isDarkMode
                                ? theme.colorScheme.onPrimary
                                : kDarkGreenColor,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: 
                            isDarkMode
                                ? theme.colorScheme.onSurfaceVariant
                                : kGinColor,
                      hintText: 'Search Bouquet',
                      hintStyle: TextStyle(color: kGreyColor),
                      prefixIcon: Icon(
                        Icons.search,
                        color:
                            isDarkMode
                                ? theme.primaryColorDark
                                : kDarkGreenColor,
                        size: 26.0,
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        color:
                            isDarkMode
                                ? theme.primaryColorDark
                                : kDarkGreenColor,
                        iconSize: 26.0,
                        splashRadius: 20.0,
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              isDarkMode
                                  ? theme.colorScheme.onSurfaceVariant
                                  : kGinColor,
                        ),
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              isDarkMode
                                  ? theme.colorScheme.onSurfaceVariant
                                  : kGinColor,
                        ),
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              isDarkMode
                                  ? theme.colorScheme.onSurfaceVariant
                                  : kGinColor,
                        ),
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  CategorySelector(
                    selected: selected,
                    categories: const [
                      'Recommended',
                      'Wedding',
                      'Birthday',
                      'Graduation',
                    ],
                    onTap: (index) {
                      setState(() {
                        selected = index;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 9,
              child: StreamBuilder<List<Bouquet>>(
                stream: _firestoreService.getBouquets(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final allBouquets = snapshot.data!;
                  final filteredBouquets = _filterBouquets(
                    allBouquets,
                    _searchQuery,
                  );

                  if (_searchQuery.isNotEmpty && filteredBouquets.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 50, color: kGreyColor),
                          SizedBox(height: 16),
                          Text(
                            'No bouquets found',
                            style: TextStyle(
                              color:
                                  isDarkMode
                                      ? theme.colorScheme.onSurfaceVariant
                                      : kDarkGreenColor,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  // Filtres selon les critères
                  final recommended = _filterBouquets(
                    allBouquets.where((b) => b.stars > 4.3).toList(),
                    _searchQuery,
                  );

                  final highlyRated = _filterBouquets(
                    allBouquets.where((b) => b.stars > 4.5).toList(),
                    _searchQuery,
                  );

                  final wedding = _filterBouquets(
                    allBouquets
                        .where((b) => b.categorie.toLowerCase() == 'wedding')
                        .toList(),
                    _searchQuery,
                  );

                  final birthday = _filterBouquets(
                    allBouquets
                        .where((b) => b.categorie.toLowerCase() == 'birthday')
                        .toList(),
                    _searchQuery,
                  );

                  final graduation = _filterBouquets(
                    allBouquets
                        .where((b) => b.categorie.toLowerCase() == 'graduation')
                        .toList(),
                    _searchQuery,
                  );

                  // Sélection des bouquets selon l'onglet choisi
                  List<Bouquet> selectedBouquets = [];
                  String sectionTitle = '';

                  switch (selected) {
                    case 0: // Recommended
                      selectedBouquets = recommended;
                      sectionTitle = 'Recommended bouquet';
                      break;
                    case 1: // Wedding
                      selectedBouquets = wedding;
                      sectionTitle = 'Wedding Bouquets';
                      break;
                    case 2: // Birthday
                      selectedBouquets = birthday;
                      sectionTitle = 'Birthday Bouquets';
                      break;
                    case 3: // Graduation
                      selectedBouquets = graduation;
                      sectionTitle = 'Graduation Bouquets';
                      break;
                    default:
                      selectedBouquets = recommended;
                      sectionTitle = 'Recommended Bouquets';
                  }

                  return CustomScrollView(
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20.0,
                                bottom: 16.0,
                              ),
                              child: Text(
                                sectionTitle,
                                style: TextStyle(
                                  color:
                                      isDarkMode
                                          ? theme.colorScheme.onSurfaceVariant
                                          : kDarkGreenColor,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Container(
                              height: 290.0,
                              alignment: Alignment.bottomCenter,
                              child: SizedBox(
                                height: 220.0,
                                child: ListView.separated(
                                  clipBehavior: Clip.none,
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: selectedBouquets.length,
                                  separatorBuilder: (context, index) {
                                    return const SizedBox(width: 20.0);
                                  },
                                  itemBuilder: (context, index) {
                                    final bouquet = selectedBouquets[index];
                                    return BouquetCard(
                                      bouquet: bouquet,
                                      heroTag: 'bouquet-${bouquet.id}',
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => FlowerDetails(
                                                  bouquet: bouquet,
                                                ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20.0,
                                bottom: 16.0,
                              ),
                              child: Text(
                                'Top Picks',
                                style: TextStyle(
                                  color:
                                      isDarkMode
                                          ? theme.colorScheme.onSurfaceVariant
                                          : kDarkGreenColor,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 60.0,
                              child: ListView.separated(
                                itemCount: highlyRated.length,
                                clipBehavior: Clip.none,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  final bouquet = highlyRated[index];
                                  return Hero(
                                    tag: 'top-pick-${bouquet.id}',
                                    child: Material(
                                      type: MaterialType.transparency,
                                      child: RecentlyViewedCard(
                                        plantName: bouquet.name,
                                        plantInfo:
                                            "${bouquet.categorie} • ${bouquet.height}",
                                        image:
                                            bouquet.assetImagePath != null
                                                ? AssetImage(
                                                  bouquet.assetImagePath!,
                                                )
                                                : const AssetImage(
                                                  'assets/placeholder.png',
                                                ),
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder:
                                                  (context) => FlowerDetails(
                                                    bouquet: bouquet,
                                                  ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) {
                                  return const SizedBox(width: 20.0);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RecentlyViewedCard extends StatelessWidget {
  const RecentlyViewedCard({
    required this.plantName,
    required this.plantInfo,
    required this.image,
    required this.onTap, // Ajoutez ce paramètre
    super.key,
  });

  final String plantName;
  final String plantInfo;
  final ImageProvider<Object> image;
  final VoidCallback onTap; // Ajoutez cette propriété

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return GestureDetector(
      // Enveloppez avec GestureDetector
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 60.0,
            height: 60.0,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(image: image, fit: BoxFit.cover),
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          const SizedBox(width: 24.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                plantName,
                style: GoogleFonts.poppins(
                  color:
                      isDarkMode
                          ? theme.colorScheme.onSurfaceVariant
                          : kDarkGreenColor,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                plantInfo,
                style: GoogleFonts.poppins(
                  color:
                      isDarkMode
                          ? theme.colorScheme.onSurfaceVariant
                          : kGreyColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.selected,
    required this.categories,
    required this.onTap,
  });

  final int selected;
  final List<String> categories;
  final Function(int) onTap;

  @override
  Widget build(BuildContext context) {
  final theme = Theme.of(context);
  final isDarkMode = theme.brightness == Brightness.dark;
  
  return SizedBox(
    height: 34.0,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        for (int i = 0; i < categories.length; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            padding: EdgeInsets.symmetric(
              vertical: selected == i ? 8.0 : 0.0,
              horizontal: selected == i ? 12.0 : 0.0,
            ),
            decoration: BoxDecoration(
              color: selected == i 
                  ? isDarkMode 
                      ? theme.colorScheme.secondaryContainer 
                      : kGinColor 
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: GestureDetector(
              onTap: () => onTap(i),
              child: Align(
                child: Text(
                  categories[i],
                  style: TextStyle(
                    color: selected == i 
                        ? isDarkMode
                            ? theme.colorScheme.onSecondaryContainer // Texte dark mode
                            : kDarkGreenColor // Texte light mode
                        : isDarkMode
                            ? theme.colorScheme.onSurfaceVariant // Texte non sélectionné dark
                            : kGreyColor, // Texte non sélectionné light
                    fontWeight: FontWeight.w500,
                    fontSize: 15.0,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
}