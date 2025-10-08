import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';

import '../../style/app_colors.dart';
import '../../style/app_text_styles.dart';

enum AppButtonType {
  primary,
  secondary,
  outline,
  text,
}

enum AppButtonState {
  enabled,
  loading,
  disabled,
}

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonState state;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final IconData? icon;
  final Widget? iconWidget;
  final bool isIconLeading;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? elevation;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.state = AppButtonState.enabled,
    this.width,
    this.height,
    this.padding,
    this.icon,
    this.iconWidget,
    this.isIconLeading = true,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.elevation,
  });

  bool get _isEnabled => state == AppButtonState.enabled && onPressed != null;

  bool get _isLoading => state == AppButtonState.loading;

  bool get _isDisabled => state == AppButtonState.disabled || onPressed == null;

  Color get _backgroundColor {
    if (backgroundColor != null) return backgroundColor!;

    if (_isDisabled) return AppColors.disabled.withOpacity(0.3);

    switch (type) {
      case AppButtonType.primary:
        return AppColors.primary;
      case AppButtonType.secondary:
        return AppColors.secondary;
      case AppButtonType.outline:
        return Colors.transparent;
      case AppButtonType.text:
        return Colors.transparent;
    }
  }

  Color get _foregroundColor {
    if (textColor != null) return textColor!;

    if (_isDisabled) return AppColors.disabled;

    switch (type) {
      case AppButtonType.primary:
        return Colors.white;
      case AppButtonType.secondary:
        return AppColors.textPrimary;
      case AppButtonType.outline:
        return AppColors.primary;
      case AppButtonType.text:
        return AppColors.primary;
    }
  }

  BorderSide get _borderSide {
    switch (type) {
      case AppButtonType.outline:
        return BorderSide(
          color: _isDisabled ? AppColors.disabled : AppColors.primary,
          width: 1.5,
        );
      case AppButtonType.primary:
      case AppButtonType.secondary:
      case AppButtonType.text:
        return BorderSide.none;
    }
  }

  Widget _buildContent() {
    final textWidget = Text(
      text,
      style: (textStyle ?? AppTextStyles.button).copyWith(
        color: _foregroundColor,
        fontWeight: FontWeight.w600,
      ),
    );

    if (_isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_foregroundColor),
            ),
          ),
          textWidget,
        ],
      );
    }

    final iconWidget = this.iconWidget ??
        (icon != null
            ? Icon(
                icon,
                size: 20,
                color: _foregroundColor,
              )
            : null);

    if (iconWidget != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: isIconLeading
            ? [
                iconWidget,
                textWidget,
              ]
            : [
                textWidget,
                iconWidget,
              ],
      );
    }

    return textWidget;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 54,
      child: ElevatedButton(
        onPressed: _isEnabled && !_isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: _backgroundColor,
          foregroundColor: _foregroundColor,
          elevation: elevation ?? (type == AppButtonType.text ? 0 : 2),
          shadowColor: AppColors.gray300,
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: context.rsP(mobile: 20),
                vertical: context.rsP(mobile: 12),
              ),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(8),
            side: _borderSide,
          ),
          // Animation and interaction styles
          animationDuration: const Duration(milliseconds: 200),
        ).copyWith(
          // Custom state styles for better interaction feedback
          backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.pressed) && _isEnabled) {
              return _backgroundColor.withOpacity(0.8);
            }
            if (states.contains(WidgetState.hovered) && _isEnabled) {
              return _backgroundColor.withOpacity(0.9);
            }
            return _backgroundColor;
          }),
          overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.pressed)) {
              return _foregroundColor.withOpacity(0.1);
            }
            if (states.contains(WidgetState.hovered)) {
              return _foregroundColor.withOpacity(0.05);
            }
            return Colors.transparent;
          }),
        ),
        child: _buildContent(),
      ),
    );
  }

  // Convenience factory constructors for common button types
  static AppButton primaryButton({
    required String text,
    required VoidCallback? onPressed,
    AppButtonState state = AppButtonState.enabled,
    double? width,
    double? height,
    IconData? icon,
    Widget? iconWidget,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.primary,
      state: state,
      width: width,
      height: height,
      icon: icon,
      iconWidget: iconWidget,
    );
  }

  static AppButton secondaryButton({
    required String text,
    required VoidCallback? onPressed,
    AppButtonState state = AppButtonState.enabled,
    double? width,
    double? height,
    IconData? icon,
    Widget? iconWidget,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.secondary,
      state: state,
      width: width,
      height: height,
      icon: icon,
      iconWidget: iconWidget,
    );
  }

  static AppButton outlineButton({
    required String text,
    required VoidCallback? onPressed,
    AppButtonState state = AppButtonState.enabled,
    double? width,
    double? height,
    IconData? icon,
    Widget? iconWidget,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.outline,
      state: state,
      width: width,
      height: height,
      icon: icon,
      iconWidget: iconWidget,
    );
  }

  static AppButton textButton({
    required String text,
    required VoidCallback? onPressed,
    AppButtonState state = AppButtonState.enabled,
    double? width,
    double? height,
    IconData? icon,
    Widget? iconWidget,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.text,
      state: state,
      width: width,
      height: height,
      icon: icon,
      iconWidget: iconWidget,
    );
  }
}
