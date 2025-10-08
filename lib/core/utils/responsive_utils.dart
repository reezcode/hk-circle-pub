import 'package:flutter/material.dart';

/// Utility class for responsive design across different screen sizes
/// Replaces ScreenUtil with proper breakpoint-based responsive design
class ResponsiveUtils {
  ResponsiveUtils._();

  // Breakpoint definitions
  static const double mobileBreakpoint = 640;
  static const double tabletBreakpoint = 768;
  static const double desktopBreakpoint = 1024;

  /// Check if current screen is mobile size
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < tabletBreakpoint;
  }

  /// Check if current screen is tablet size
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= tabletBreakpoint && width < desktopBreakpoint;
  }

  /// Check if current screen is desktop size
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktopBreakpoint;
  }

  /// Get screen size category
  static ScreenSize getScreenSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopBreakpoint) return ScreenSize.desktop;
    if (width >= tabletBreakpoint) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }

  /// Get responsive font size based on screen size
  static double getResponsiveFontSize(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    switch (getScreenSize(context)) {
      case ScreenSize.desktop:
        return desktop ?? tablet ?? mobile;
      case ScreenSize.tablet:
        return tablet ?? mobile * 1.1;
      case ScreenSize.mobile:
        return mobile;
    }
  }

  /// Get responsive padding based on screen size
  static double getResponsivePadding(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    switch (getScreenSize(context)) {
      case ScreenSize.desktop:
        return desktop ?? mobile * 1.5;
      case ScreenSize.tablet:
        return tablet ?? mobile * 1.25;
      case ScreenSize.mobile:
        return mobile;
    }
  }

  /// Get responsive margin based on screen size
  static double getResponsiveMargin(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return getResponsivePadding(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get responsive border radius
  static double getResponsiveBorderRadius(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    switch (getScreenSize(context)) {
      case ScreenSize.desktop:
        return desktop ?? mobile;
      case ScreenSize.tablet:
        return tablet ?? mobile;
      case ScreenSize.mobile:
        return mobile;
    }
  }

  /// Get responsive icon size
  static double getResponsiveIconSize(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    switch (getScreenSize(context)) {
      case ScreenSize.desktop:
        return desktop ?? mobile * 1.2;
      case ScreenSize.tablet:
        return tablet ?? mobile * 1.1;
      case ScreenSize.mobile:
        return mobile;
    }
  }

  /// Get responsive spacing for components
  static double getResponsiveSpacing(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return getResponsivePadding(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get responsive width for containers
  static double? getResponsiveWidth(
    BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
  }) {
    switch (getScreenSize(context)) {
      case ScreenSize.desktop:
        return desktop;
      case ScreenSize.tablet:
        return tablet;
      case ScreenSize.mobile:
        return mobile;
    }
  }

  /// Get responsive height for containers
  static double? getResponsiveHeight(
    BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
  }) {
    return getResponsiveWidth(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}

/// Responsive padding helper
class ResponsivePadding {
  static EdgeInsets all(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    final padding = ResponsiveUtils.getResponsivePadding(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
    return EdgeInsets.all(padding);
  }

  static EdgeInsets symmetric(
    BuildContext context, {
    double? horizontal,
    double? vertical,
    double? mobileHorizontal,
    double? mobileVertical,
    double? tabletHorizontal,
    double? tabletVertical,
    double? desktopHorizontal,
    double? desktopVertical,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal ??
          ResponsiveUtils.getResponsivePadding(
            context,
            mobile: mobileHorizontal ?? 0,
            tablet: tabletHorizontal,
            desktop: desktopHorizontal,
          ),
      vertical: vertical ??
          ResponsiveUtils.getResponsivePadding(
            context,
            mobile: mobileVertical ?? 0,
            tablet: tabletVertical,
            desktop: desktopVertical,
          ),
    );
  }

  static EdgeInsets only(
    BuildContext context, {
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    return EdgeInsets.only(
      left: left ?? 0,
      top: top ?? 0,
      right: right ?? 0,
      bottom: bottom ?? 0,
    );
  }
}

/// Screen size enumeration
enum ScreenSize {
  mobile,
  tablet,
  desktop,
}

/// Extension for easy responsive values
extension ResponsiveContext on BuildContext {
  bool get isMobile => ResponsiveUtils.isMobile(this);
  bool get isTablet => ResponsiveUtils.isTablet(this);
  bool get isDesktop => ResponsiveUtils.isDesktop(this);
  ScreenSize get screenSize => ResponsiveUtils.getScreenSize(this);

  double rsF({
    required double mobile,
    double? tablet,
    double? desktop,
  }) =>
      ResponsiveUtils.getResponsiveFontSize(
        this,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      );

  double rsP({
    required double mobile,
    double? tablet,
    double? desktop,
  }) =>
      ResponsiveUtils.getResponsivePadding(
        this,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      );

  double rsW({
    double? mobile,
    double? tablet,
    double? desktop,
  }) =>
      ResponsiveUtils.getResponsiveWidth(
        this,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      ) ??
      0;

  double rsH({
    double? mobile,
    double? tablet,
    double? desktop,
  }) =>
      ResponsiveUtils.getResponsiveHeight(
        this,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      ) ??
      0;
}
