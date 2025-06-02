
import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF4361EE);
  static const Color primaryDark = Color(0xFF3A0CA3);
  static const Color primaryLight = Color(0xFF4CC9F0);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF7209B7);
  static const Color secondaryLight = Color(0xFFB5179E);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF66BB6A);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFEF5350);
  static const Color info = Color(0xFF42A5F5);
  
  // Greyscale
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey900 = Color(0xFF212121);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey50 = Color(0xFFFAFAFA);
  
  // Backgrounds
  static const Color background = Color(0xFFF8F9FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFFBDBDBD);
  
  // Border Colors
  static const Color borderLight = Color(0xFFEEEEEE);
  static const Color borderDark = Color(0xFFE0E0E0);
  
  // Transparent
  static const Color transparent = Color(0x00000000);
  
  // Social Colors
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color googleRed = Color(0xFFDB4437);
  static const Color twitterBlue = Color(0xFF1DA1F2);
  
  // Utility Methods
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  static Color primaryWithOpacity(double opacity) {
    return primary.withOpacity(opacity);
  }
  
  static Color greyWithShade(int shade, [double? opacity]) {
    switch(shade) {
      case 50: return opacity != null ? grey50.withOpacity(opacity) : grey50;
      case 100: return opacity != null ? grey100.withOpacity(opacity) : grey100;
      case 200: return opacity != null ? grey200.withOpacity(opacity) : grey200;
      case 300: return opacity != null ? grey300.withOpacity(opacity) : grey300;
      case 400: return opacity != null ? grey400.withOpacity(opacity) : grey400;
      case 500: return opacity != null ? grey500.withOpacity(opacity) : grey500;
      case 600: return opacity != null ? grey600.withOpacity(opacity) : grey600;
      case 700: return opacity != null ? grey700.withOpacity(opacity) : grey700;
      case 800: return opacity != null ? grey800.withOpacity(opacity) : grey800;
      case 900: return opacity != null ? grey900.withOpacity(opacity) : grey900;
      default: return opacity != null ? grey500.withOpacity(opacity) : grey500;
    }
  }
}