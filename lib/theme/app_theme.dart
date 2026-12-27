import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aio/theme/app_light_colors.dart';
import 'package:aio/theme/app_dark_colors.dart';

class AppTheme {
  final lightTheme = ThemeData.light(useMaterial3: false).copyWith(
    textTheme: GoogleFonts.openSansTextTheme(),
    iconTheme: const IconThemeData(color: AppLightColors.iconColor, size: 28),
    scaffoldBackgroundColor: AppLightColors.neutral100,
    primaryColor: AppLightColors.primaryLight,
    // colorScheme: const ColorScheme.light(
    //   background: AppLightColors.neutral100,
    //   error: AppLightColors.funcRadicalRed,
    // ),
    highlightColor: Colors.transparent,
    splashColor: Colors.transparent,
    hoverColor: Colors.transparent,
    disabledColor: AppLightColors.neutral1100.withValues(alpha: 0.24),
    cardColor: AppLightColors.neutral100,
    secondaryHeaderColor: AppLightColors.primaryLight,
    hintColor: AppLightColors.primaryDark,
    buttonTheme: const ButtonThemeData(
      height: 48,
      buttonColor: AppLightColors.primaryLight,
      disabledColor: AppLightColors.neutral200,
      hoverColor: AppLightColors.primaryLight,
      highlightColor: AppLightColors.primaryLight,
    ),

    appBarTheme: const AppBarTheme().copyWith(
        backgroundColor: AppLightColors.primaryDark,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppLightColors.neutral100),
        actionsIconTheme:
            const IconThemeData(color: AppLightColors.neutral800)),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppLightColors.primaryDark,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: false);
    const surface = AppDarkColors.neutral100;
    const text = AppDarkColors.neutral1100;
    const primary = AppDarkColors.primaryDark;
    return base.copyWith(
      // Without a base theme Google Fonts uses the light (black) text colors.
      textTheme: GoogleFonts.openSansTextTheme(base.textTheme)
          .apply(bodyColor: text, displayColor: text),
      // Primary is a light tone here, so what sits on it is the dark surface.
      colorScheme: const ColorScheme.dark(
        primary: primary,
        onPrimary: surface,
        secondary: primary,
        onSecondary: surface,
        surface: surface,
        onSurface: text,
        error: AppDarkColors.funcRadicalRed,
      ),
      iconTheme:
          const IconThemeData(color: AppDarkColors.iconColor, size: 28),
      scaffoldBackgroundColor: surface,
      canvasColor: surface,
      cardColor: surface,
      primaryColor: primary,
      dividerColor: AppDarkColors.neutral300,
      hintColor: AppDarkColors.neutral600,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppDarkColors.appBar,
        foregroundColor: text,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: text),
        actionsIconTheme: IconThemeData(color: text),
      ),
      bottomAppBarTheme: base.bottomAppBarTheme.copyWith(color: surface),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: surface,
      ),
      textSelectionTheme: const TextSelectionThemeData(cursorColor: primary),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
