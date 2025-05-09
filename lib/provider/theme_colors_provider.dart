import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';

class ThemeColors {
  final BuildContext context;

  ThemeColors(this.context);

  bool get isDarkMode => 
      Provider.of<ThemeProvider>(context, listen: false).themeMode == ThemeMode.dark;

  // Couleurs principales
  Color get darkGreen => isDarkMode ? const Color(0xFF8AC6A1) : const Color(0xFF184A2C);
  Color get gin => isDarkMode ? const Color(0xFF2A3E30) : const Color(0xFFE5F0EA);
  Color get spiritedGreen => isDarkMode ? const Color(0xFF4A6655) : const Color(0xFFC1DFCB);
  Color get foam => isDarkMode ? const Color(0xFF1E2A22) : const Color(0xFFEBFDF2);
  Color get grey => isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600;

  // TextStyles
  TextStyle billTextStyle({required bool useDarkGreen}) => TextStyle(
    color: useDarkGreen ? darkGreen : grey,
    fontSize: 15.0,
  );
}