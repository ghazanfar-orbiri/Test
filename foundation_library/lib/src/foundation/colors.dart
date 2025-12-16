import 'package:flutter/material.dart';

class AppColors {
  final Color primaryColor;
  final Color secondaryColor;
  final Color whiteColor;
  final Color cardBgColor;
  final Color textColor;
  final Color darkGreyText;
  final Color disabledTextColor;
  final Color lightGreyText;
  final Color unfocusedBorderColor;
  final Color disabledBorderColor;
  final Color disabledButtonColor;
  final Color iconColor;
  final Color successColor;
  final Color errorColor;
  final Color warningColor;
  final Color infoColor;
  final Color completeStatusColor;
  final Color greenAccent;
  final Color enablethumColor;
  final Color disbalethumColor;

  const AppColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.whiteColor,
    required this.cardBgColor,
    required this.textColor,
    required this.darkGreyText,
    required this.disabledTextColor,
    required this.lightGreyText,
    required this.unfocusedBorderColor,
    required this.disabledBorderColor,
    required this.disabledButtonColor,
    required this.iconColor,
    required this.successColor,
    required this.errorColor,
    required this.warningColor,
    required this.infoColor,
    required this.completeStatusColor,
    required this.greenAccent,
    required this.enablethumColor,
    required this.disbalethumColor,
  });
 }

/// Builds a ThemeData from the provided AppColors
ThemeData buildThemeData(AppColors colors) {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    hintColor: colors.lightGreyText,
    dividerColor: colors.lightGreyText,
    unselectedWidgetColor: colors.lightGreyText,
    disabledColor: colors.lightGreyText,

    // Icon theme
    iconTheme: IconThemeData(
      color: colors.lightGreyText,
      size: 24,
    ),

    // Card theme
    cardTheme: CardThemeData(
      color: colors.cardBgColor,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),

    // Color scheme
    colorScheme: ColorScheme.light(
      primary: colors.primaryColor,
      secondary: colors.secondaryColor,
      surface: colors.whiteColor,
      error: colors.errorColor,
      onPrimary: colors.whiteColor,
      onSecondary: colors.whiteColor,
      onSurface: colors.textColor,
      onError: colors.whiteColor,
      shadow: colors.lightGreyText,
      outline: colors.lightGreyText,
      tertiary: colors.completeStatusColor,
      onTertiary: colors.successColor,
      tertiaryFixed:colors.greenAccent,
      errorContainer:colors.warningColor,
      onErrorContainer:colors.infoColor
    ),

    scaffoldBackgroundColor: colors.whiteColor,

    // AppBar theme
    appBarTheme: AppBarTheme(
      backgroundColor: colors.whiteColor,
      foregroundColor: colors.textColor,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(
        color: colors.textColor,
        size: 24,
      ),
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
    ),

    // Elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colors.primaryColor,
        foregroundColor: colors.whiteColor,
        disabledBackgroundColor: colors.disabledButtonColor,
        disabledForegroundColor: colors.disabledTextColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Outlined button theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.primaryColor,
        disabledForegroundColor: colors.disabledTextColor,
        side: BorderSide(
          color: colors.primaryColor,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ).copyWith(
        side: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return BorderSide(
              color: colors.disabledBorderColor,
              width: 1.5,
            );
          }
          return BorderSide(
            color: colors.primaryColor,
            width: 1.5,
          );
        }),
      ),
    ),

    // Text button theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colors.primaryColor,
        disabledForegroundColor: colors.disabledTextColor,
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.whiteColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colors.unfocusedBorderColor,
      ),
      floatingLabelStyle: MaterialStateTextStyle.resolveWith((states) {
        if (states.contains(MaterialState.error)) {
          return TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: colors.errorColor,
          );
        }
        return TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: colors.primaryColor,
        );
      }),
      hintStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: colors.unfocusedBorderColor,
      ),
      errorStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colors.errorColor,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(
          color: colors.unfocusedBorderColor,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(
          color: colors.primaryColor,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(
          color: colors.errorColor,
          width: 1,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(
          color: colors.errorColor,
          width: 1.5,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(
          color: colors.disabledBorderColor,
          width: 1,
        ),
      ),
    ),

    // Text theme
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Inter',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: colors.textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: colors.darkGreyText,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: colors.textColor,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: colors.darkGreyText,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colors.darkGreyText,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: colors.darkGreyText,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Inter',
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: colors.disabledTextColor,
      ),
    ),

    // Divider theme
    dividerTheme: DividerThemeData(
      color: colors.unfocusedBorderColor,
      thickness: 1,
      space: 1,
    ),

    // Bottom sheet theme
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.whiteColor,
      elevation: 4,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
    ),

    // Snackbar theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colors.textColor,
      contentTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: colors.whiteColor,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
/// Color palette and theme helpers for Orbiri apps