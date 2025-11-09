import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_config.dart';

class ThemeHelper {
  static final AppConfig config = AppConfig.defaultConfig;
  static final ThemeConfig themeConfig = config.theme;

  static Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  static Color get primaryColor => hexToColor(themeConfig.primaryColor);
  static Color get secondaryColor => hexToColor(themeConfig.secondaryColor);
  static Color get backgroundColor => hexToColor(themeConfig.backgroundColor);
  static Color get textColor => hexToColor(themeConfig.textColor);

  static ThemeData getTheme() {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: ColorScheme.light(
        primary: primaryColor,
        secondary: primaryColor,
        surface: backgroundColor,
        background: backgroundColor,
        onPrimary: secondaryColor,
        onSecondary: textColor,
        onSurface: textColor,
        onBackground: textColor,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: textColor,
      ),
      useMaterial3: true,
    );
  }

  static BoxDecoration getGlassmorphismDecoration({
    Color? color,
    double borderRadius = 12.0,
    double blur = 10.0,
  }) {
    if (!themeConfig.glassmorphism) {
      return BoxDecoration(
        color: color ?? Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 0,
          ),
        ],
      );
    }

    // Glassmorphism effect for light theme
    return BoxDecoration(
      color: (color ?? Colors.white).withOpacity(0.7),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: Colors.white.withOpacity(0.8),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: primaryColor.withOpacity(0.1),
          blurRadius: blur,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 20,
          spreadRadius: 0,
        ),
      ],
    );
  }

  static TextStyle getHeadingStyle({double? fontSize, FontWeight? fontWeight}) {
    return TextStyle(
      fontSize: fontSize ?? 36,
      fontWeight: fontWeight ?? FontWeight.bold,
      color: textColor,
      fontFamily: themeConfig.fontFamily,
    );
  }

  static TextStyle getBodyStyle({double? fontSize, Color? color}) {
    return TextStyle(
      fontSize: fontSize ?? 16,
      color: color ?? textColor.withOpacity(0.8),
      fontFamily: themeConfig.fontFamily,
      height: 1.6,
    );
  }
}
