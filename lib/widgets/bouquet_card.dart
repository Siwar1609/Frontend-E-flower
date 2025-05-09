import 'package:flowerapp/components/curve.dart';
import 'package:flowerapp/constants.dart';
import 'package:flowerapp/models/bouquet.dart';
import 'package:flowerapp/provider/favorite_provider.dart';
import 'package:flutter/material.dart';

class BouquetCard extends StatefulWidget {
  const BouquetCard({
    required this.bouquet,
    required this.heroTag,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  final Bouquet bouquet;
  final String heroTag;
  final VoidCallback onTap;

  @override
  _BouquetCardState createState() => _BouquetCardState();
}

class _BouquetCardState extends State<BouquetCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleFavorite(BuildContext context) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    final provider = FavoriteProvider.of(context, listen: false);
    if (!provider.isExist(widget.bouquet)) {
      await _controller.forward();
      await _controller.reverse();
      await Future.delayed(const Duration(milliseconds: 200));
    }

    provider.toggleFavourite(widget.bouquet);
    setState(() => _isProcessing = false);
  }

  @override
  Widget build(BuildContext context) {
    final provider = FavoriteProvider.of(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Hero(
      tag: widget.heroTag, // Utilisez le heroTag passé en paramètre
      child: GestureDetector(
        onTap: widget.onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 220,
              width: 185,
              decoration: BoxDecoration(
                color:
                    isDarkMode ? theme.colorScheme.onSurfaceVariant.withOpacity(0.7) : kGinColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: CustomPaint(painter: CurvePainter(context)),
            ),

            Positioned(
              left: 8,
              bottom: 70,
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 124,
                  maxHeight: 240,
                ),
                child:
                    widget.bouquet.assetImagePath != null
                        ? Image.asset(widget.bouquet.assetImagePath!)
                        : const Placeholder(),
              ),
            ),

            Positioned(
              right: 10,
              top: 10,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: GestureDetector(
                  onTap: () => _handleFavorite(context),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color:
                          isDarkMode
                              ? theme.colorScheme.onSurfaceVariant
                              : const Color.fromARGB(
                                255,
                                246,
                                244,
                                244,
                              ).withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(98, 0, 0, 0),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      provider.isExist(widget.bouquet)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color:
                          provider.isExist(widget.bouquet)
                              ? Colors.red
                              : kDarkGreenColor,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                width: 185,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Flexible(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.bouquet.categorie,
                              style: TextStyle(
                                color:
                                    isDarkMode
                                        ? theme.primaryColorDark
                                        : kDarkGreenColor,
                                fontWeight: FontWeight.w200,
                                fontSize: 11
                              ),
                            ),
                            const SizedBox(height: 0.2),
                            Expanded(
                              child: Text(
                                widget.bouquet.name,
                                overflow: TextOverflow.fade,
                                maxLines: 1,
                                softWrap: false,
                                style: TextStyle(
                                  color:
                                      isDarkMode
                                          ? theme.primaryColorDark
                                          : kDarkGreenColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isDarkMode
                                  ? const Color.fromARGB(91, 0, 0, 0)
                                  : kFoamColor,

                          borderRadius: BorderRadius.circular(20),
                        ),
                        constraints: const BoxConstraints(maxWidth: 90),
                        child: Text(
                          '${widget.bouquet.price}DT',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            color:
                                isDarkMode
                                    ? theme.primaryColorDark
                                    : kDarkGreenColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
