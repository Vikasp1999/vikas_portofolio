import 'package:flutter/material.dart';
import '../config/app_config.dart';

class ResponsiveHelper {
  static final AppConfig config = AppConfig.defaultConfig;
  static final Breakpoints breakpoints = config.responsiveDesign.breakpoints;

  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < breakpoints.tablet;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= breakpoints.tablet && width < breakpoints.largeTablet;
  }

  static bool isLargeTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= breakpoints.largeTablet && width < breakpoints.desktop;
  }

  static bool isDesktop(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= breakpoints.desktop && width < breakpoints.ultraWide;
  }

  static bool isUltraWide(BuildContext context) {
    return MediaQuery.of(context).size.width >= breakpoints.ultraWide;
  }

  static String getLayoutType(BuildContext context) {
    if (isMobile(context)) {
      return config.responsiveDesign.layoutRules.mobile;
    } else if (isTablet(context) || isLargeTablet(context)) {
      return config.responsiveDesign.layoutRules.tablet;
    } else if (isDesktop(context)) {
      return config.responsiveDesign.layoutRules.desktop;
    } else {
      return config.responsiveDesign.layoutRules.ultraWide;
    }
  }

  static int getGridColumns(BuildContext context, String layoutType) {
    switch (layoutType) {
      case 'single_column':
        return 1;
      case 'dual_column':
        return 2;
      case 'two_or_three_column':
        return 3;
      case 'four_column':
        return 4;
      default:
        return 2;
    }
  }

  static double getPadding(BuildContext context) {
    if (isMobile(context)) {
      return 20.0;
    } else if (isTablet(context)) {
      return 40.0;
    } else if (isLargeTablet(context)) {
      return 60.0;
    } else {
      return 80.0;
    }
  }

  static double getMaxContentWidth(BuildContext context) {
    if (isMobile(context)) {
      return double.infinity;
    } else if (isTablet(context)) {
      return 600.0;
    } else if (isLargeTablet(context)) {
      return 900.0;
    } else if (isDesktop(context)) {
      return 1200.0;
    } else {
      return 1600.0;
    }
  }
}
