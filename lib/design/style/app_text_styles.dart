import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  /// Title text style - used for main headings
  static TextStyle get title => GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get appBar => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  /// Subtitle text style - used for section headers
  static TextStyle get subtitle => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
        letterSpacing: -0.25,
      );

  /// Body text style - used for main content text
  static TextStyle get body => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        letterSpacing: 0,
      );

  static TextStyle get heading3 => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: 0,
      );

  /// Description text style - used for secondary/helper text (gray)
  static TextStyle get description => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textDescription,
        letterSpacing: 0.25,
      );

  // Additional utility text styles

  /// Small text style - for captions and labels
  static TextStyle get small => GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        letterSpacing: 0.4,
      );

  static TextStyle get xSmall => GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        letterSpacing: 0.4,
      );

  /// Button text style - for buttons and CTAs
  static TextStyle get button => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
        letterSpacing: 0.5,
      );

  // Variations for different contexts

  /// White versions for use on colored backgrounds
  static TextStyle get titleOnPrimary =>
      title.copyWith(color: AppColors.onPrimary);
  static TextStyle get subtitleOnPrimary =>
      subtitle.copyWith(color: AppColors.onPrimary);
  static TextStyle get bodyOnPrimary =>
      body.copyWith(color: AppColors.onPrimary);
  static TextStyle get smallOnPrimary =>
      small.copyWith(color: AppColors.onPrimary);
  static TextStyle get descriptionOnPrimary =>
      description.copyWith(color: AppColors.onPrimary.withOpacity(0.8));

  /// Error state versions
  static TextStyle get error => body.copyWith(color: AppColors.error);
  static TextStyle get success => body.copyWith(color: AppColors.success);
  static TextStyle get warning => body.copyWith(color: AppColors.warning);
  static TextStyle get info => body.copyWith(color: AppColors.info);
}
