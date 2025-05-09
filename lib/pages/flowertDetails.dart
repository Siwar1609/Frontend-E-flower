import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flowerapp/constants.dart';
import 'package:flowerapp/models/bouquet.dart';
import 'package:flowerapp/pages/cart_page.dart';
import 'package:flowerapp/provider/cart_provider.dart';

class FlowerDetails extends StatefulWidget {
  const FlowerDetails({required this.bouquet, Key? key}) : super(key: key);

  final Bouquet bouquet;

  @override
  State<FlowerDetails> createState() => _FlowerDetailsState();
}

class _FlowerDetailsState extends State<FlowerDetails> {
  late Bouquet currentBouquet;
  int quantity = 1;

  @override
  void initState() {
    super.initState();
    currentBouquet = widget.bouquet;
  }

  void _navigateToCart() {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final bouquetWithQuantity = currentBouquet.copyWith(quantity: quantity);

    cart.addItem(bouquetWithQuantity);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartPage()),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${currentBouquet.name} ajouté au panier'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        leadingWidth: 0.0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              backgroundColor: isDarkMode 
                  ? theme.colorScheme.surface.withOpacity(0.7)
                  : Colors.grey.shade300,
              radius: 20.0,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: isDarkMode 
                      ? theme.colorScheme.onSurface 
                      : kDarkGreenColor,
                  size: 24.0,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.42,
            color: isDarkMode 
                ? theme.colorScheme.surfaceContainerLow
                : kSpiritedGreen,
            padding: const EdgeInsets.only(top: 40.0),
            child: Hero(
              tag: currentBouquet.name,
              child: currentBouquet.displayImage,
            ),
          ),
          Container(
            color: isDarkMode 
                ? theme.colorScheme.surfaceContainerLow
                : kSpiritedGreen,
            height: MediaQuery.of(context).size.height * 0.58,
            child: Container(
              decoration: BoxDecoration(
                color: isDarkMode 
                    ? theme.colorScheme.background
                    : Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              padding: const EdgeInsets.symmetric(
                vertical: 24.0,
                horizontal: 20.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentBouquet.name,
                            style: GoogleFonts.poppins(
                              fontSize: 28.0,
                              fontWeight: FontWeight.w600,
                              color: isDarkMode 
                                  ? theme.colorScheme.onBackground
                                  : kDarkGreenColor,
                            ),
                          ),
                          const SizedBox(height: 4.0),
                          Row(
                            children: [
                              Text(
                                '${(currentBouquet.price * quantity).toStringAsFixed(2)}DT',
                                style: TextStyle(
                                  color: isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF184A2C),
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6.0),
                              StarRating(
                                stars: currentBouquet.stars,
                                size: 16.0,
                                color: isDarkMode 
                                    ? Colors.orange
                                    : Colors.orange,
                                onChanged: (value) {},
                              ),
                            ],
                          ),
                        ],
                      ),
                      QuantitySelector(
                        min: 1,
                        max: 8,
                        initial: 1,
                        color: isDarkMode
                            ? theme.colorScheme.surfaceContainerLow
                            : kDarkGreenColor,
                        onChanged: (value) {
                          setState(() => quantity = value);
                        },
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 22.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'About',
                          style: GoogleFonts.poppins(
                            color: isDarkMode
                                ? theme.colorScheme.onBackground
                                : kDarkGreenColor,
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 10.0,
                            bottom: 20.0,
                          ),
                          child: Text(
                            'Ce bouquet ${currentBouquet.name} est de type ${currentBouquet.categorie}. Il apportera une touche d\'élégance et de fraîcheur à votre intérieur.',
                            style: GoogleFonts.poppins(
                              color: isDarkMode
                                  ? theme.colorScheme.onBackground.withOpacity(0.8)
                                  : kDarkGreenColor,
                            ),
                          ),
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          clipBehavior: Clip.none,
                          child: Row(
                            children: [
                              PlantMetricsWidget(
                                title: 'Height',
                                value: currentBouquet.height,
                                icon: Icons.height,
                                isDarkMode: isDarkMode,
                                theme: theme,
                              ),
                              PlantMetricsWidget(
                                title: 'Humidity',
                                value: currentBouquet.humidity,
                                icon: Icons.water_drop_outlined,
                                isDarkMode: isDarkMode,
                                theme: theme,
                              ),
                              PlantMetricsWidget(
                                title: 'Width',
                                value: currentBouquet.width,
                                icon: Icons.width_full_outlined,
                                isDarkMode: isDarkMode,
                                theme: theme,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 24.0),
                        child: CircleAvatar(
                          backgroundColor: isDarkMode
                              ? theme.colorScheme.surface
                              : kGinColor,
                          radius: 26.0,
                          child: IconButton(
                            splashRadius: 28.0,
                            icon: Icon(
                              Icons.shopping_cart_outlined,
                              color: isDarkMode
                                  ? theme.colorScheme.onSurface
                                  : kDarkGreenColor,
                              size: 28.0,
                            ),
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CartPage(),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDarkMode
                                ? const Color(0xFF184A2C)
                                : kSpiritedGreen,
                            elevation: 20.0,
                            textStyle: GoogleFonts.poppins(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w500,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                          ),
                          onPressed: _navigateToCart,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shopping_bag_outlined,
                                size: 24.0,
                                color: isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              const SizedBox(width: 10.0),
                              Text(
                                'BUY NOW',
                                style: TextStyle(
                                  color: isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF184A2C),
                                ),
                              ),
                            ],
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

class PlantMetricsWidget extends StatelessWidget {
  const PlantMetricsWidget({
    required this.title,
    required this.value,
    required this.icon,
    required this.isDarkMode,
    required this.theme,
    Key? key,
  }) : super(key: key);

  final String title;
  final String value;
  final IconData icon;
  final bool isDarkMode;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.0,
      padding: const EdgeInsets.only(right: 28.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isDarkMode
                ? theme.colorScheme.onInverseSurface 
                : kDarkGreenColor,
            radius: 28.0,
            child: Icon(
              icon, 
              color: Colors.white, 
              size: 35.0
            ),
          ),
          const SizedBox(width: 12.0),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode
                      ? theme.colorScheme.onBackground.withOpacity(0.6)
                      : kGreyColor,
                ),
              ),
              Align(
                child: Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode
                        ? theme.colorScheme.onBackground
                        : kDarkGreenColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class QuantitySelector extends StatefulWidget {
  const QuantitySelector({
    required this.min,
    required this.max,
    required this.initial,
    required this.onChanged,
    this.color = const Color(0xFF184A2C),
    Key? key,
  }) : super(key: key);

  final int min;
  final int max;
  final int initial;
  final Function(int) onChanged;
  final Color color;

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  late int quantity;

  @override
  void initState() {
    quantity = widget.initial;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.0,
      width: 95.0,
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget.onChanged(
                    quantity != widget.min ? --quantity : widget.min,
                  );
                });
              },
              child: const Icon(
                Icons.remove, 
                color: Colors.white, 
                size: 18.0
              ),
            ),
          ),
          Align(
            child: Text(
              '$quantity',
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 16.0
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget.onChanged(
                    quantity != widget.max ? ++quantity : widget.max,
                  );
                });
              },
              child: const Icon(
                Icons.add, 
                color: Colors.white, 
                size: 18.0
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  final int scale;
  final double stars;
  final Color? color;
  final double? size;
  final Function(double)? onChanged;

  const StarRating({
    this.scale = 5,
    this.stars = 0.0,
    this.size,
    this.color = Colors.orange,
    this.onChanged,
    Key? key,
  }) : super(key: key);

  Widget buildStar(BuildContext context, int index) {
    IconData icon;
    if (index >= stars) {
      icon = Icons.star_border;
    } else if (index > stars - 1 && index < stars) {
      icon = Icons.star_half;
    } else {
      icon = Icons.star;
    }
    return GestureDetector(
      onTap: () => onChanged?.call(index + 1.0),
      child: Icon(icon, color: color, size: size),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(scale, (index) => buildStar(context, index)),
    );
  }
}