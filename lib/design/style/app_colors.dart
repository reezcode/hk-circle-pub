import 'package:flutter/material.dart';

/// Custom color scheme for the HK Circle app
class AppColors {
  AppColors._();

  // Primary colors
  static const Color primary = Color.fromARGB(255, 239, 35, 110);
  static const Color secondary = Color(0xFF26A69A);

  // Primary color shades (100-900)
  static const Color primary100 = Color(0xFFFCE4EC);
  static const Color primary200 = Color(0xFFF8BBD9);
  static const Color primary300 = Color(0xFFF48FB1);
  static const Color primary400 = Color(0xFFF06292);
  static const Color primary500 =
      Color.fromARGB(255, 239, 35, 110); // Default primary
  static const Color primary600 = Color(0xFFE91E63);
  static const Color primary700 = Color(0xFFC2185B);
  static const Color primary800 = Color(0xFFAD1457);
  static const Color primary900 = Color(0xFF880E4F);

  // Secondary color shades (100-900)
  static const Color secondary100 = Color(0xFFB2DFDB);
  static const Color secondary200 = Color(0xFF80CBC4);
  static const Color secondary300 = Color(0xFF4DB6AC);
  static const Color secondary400 = Color(0xFF26A69A); // Default secondary
  static const Color secondary500 = Color(0xFF009688);
  static const Color secondary600 = Color(0xFF00897B);
  static const Color secondary700 = Color(0xFF00796B);
  static const Color secondary800 = Color(0xFF00695C);
  static const Color secondary900 = Color(0xFF004D40);

  // Success color shades (100-900)
  static const Color success100 = Color(0xFFC8E6C9);
  static const Color success200 = Color(0xFFA5D6A7);
  static const Color success300 = Color(0xFF81C784);
  static const Color success400 = Color(0xFF66BB6A);
  static const Color success500 = Color(0xFF4CAF50); // Default success
  static const Color success600 = Color(0xFF43A047);
  static const Color success700 = Color(0xFF388E3C);
  static const Color success800 = Color(0xFF2E7D32);
  static const Color success900 = Color(0xFF1B5E20);

  // Error color shades (100-900)
  static const Color error100 = Color(0xFFFFCDD2);
  static const Color error200 = Color(0xFFEF9A9A);
  static const Color error300 = Color(0xFFE57373);
  static const Color error400 = Color(0xFFEF5350);
  static const Color error500 = Color(0xFFF44336); // Default error
  static const Color error600 = Color(0xFFE53935);
  static const Color error700 = Color(0xFFD32F2F);
  static const Color error800 = Color(0xFFC62828);
  static const Color error900 = Color(0xFFB71C1C);

  // Warning color shades (100-900)
  static const Color warning100 = Color(0xFFFFE0B2);
  static const Color warning200 = Color(0xFFFFCC80);
  static const Color warning300 = Color(0xFFFFB74D);
  static const Color warning400 = Color(0xFFFFA726);
  static const Color warning500 = Color(0xFFFF9800); // Default warning
  static const Color warning600 = Color(0xFFFF8F00);
  static const Color warning700 = Color(0xFFFF6F00);
  static const Color warning800 = Color(0xFFE65100);
  static const Color warning900 = Color(0xFFBF360C);

  // Info color shades (100-900)
  static const Color info100 = Color(0xFFBBDEFB);
  static const Color info200 = Color(0xFF90CAF9);
  static const Color info300 = Color(0xFF64B5F6);
  static const Color info400 = Color(0xFF42A5F5);
  static const Color info500 = Color(0xFF2196F3); // Default info
  static const Color info600 = Color(0xFF1E88E5);
  static const Color info700 = Color(0xFF1976D2);
  static const Color info800 = Color(0xFF1565C0);
  static const Color info900 = Color(0xFF0D47A1);

  // Gray color shades (100-900)
  static const Color gray100 = Color(0xFFF5F5F5);
  static const Color gray200 = Color(0xFFEEEEEE);
  static const Color gray300 = Color(0xFFE0E0E0);
  static const Color gray400 = Color(0xFFBDBDBD);
  static const Color gray500 = Color(0xFF9E9E9E);
  static const Color gray600 = Color(0xFF757575);
  static const Color gray700 = Color(0xFF616161);
  static const Color gray800 = Color(0xFF424242);
  static const Color gray900 = Color(0xFF212121);

  // On colors (for text/icons on primary/secondary backgrounds)
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // Status colors (using the 500 variants)
  static const Color success = success500;
  static const Color error = error500;
  static const Color warning = warning500;
  static const Color info = info500;

  // State colors
  static const Color disabled = gray400;

  // Additional utility colors
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color appBar = Color.fromARGB(255, 243, 243, 243);

  static const Color onBackground = gray900;
  static const Color onSurface = gray900;

  // Gray variations for text (using gray shades)
  static const Color textPrimary = gray900;
  static const Color textSecondary = gray600;
  static const Color textDescription = gray500;
}
