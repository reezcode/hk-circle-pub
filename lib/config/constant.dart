import 'package:flutter/material.dart';
import 'package:hk_circle/design/style/app_colors.dart';

class Constant {
  static const String imagePlaceholderUrl = 'https://via.placeholder.com/150';

  static ThemeData get appTheme => ThemeData(
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.appBar,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
        ),
        useMaterial3: true,
      );
}
