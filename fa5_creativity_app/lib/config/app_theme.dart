import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_constants.dart';

class AppTheme {
  AppTheme._();

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.teal,
    onPrimary: AppColors.cream,
    secondary: AppColors.orange,
    onSecondary: AppColors.teal,
    tertiary: AppColors.sun,
    onTertiary: AppColors.teal,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.lightSurface,
    onSurface: AppColors.teal,
    onSurfaceVariant: AppColors.lightMuted,
    outline: AppColors.lightOutline,
    outlineVariant: AppColors.lightOutline,
    surfaceContainerHighest: AppColors.lightHighest,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.cream,
    onPrimary: AppColors.teal,
    secondary: AppColors.orange,
    onSecondary: AppColors.teal,
    tertiary: AppColors.sun,
    onTertiary: AppColors.teal,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.darkSurface,
    onSurface: AppColors.cream,
    onSurfaceVariant: AppColors.darkMuted,
    outline: AppColors.darkOutline,
    outlineVariant: AppColors.darkOutline,
    surfaceContainerHighest: AppColors.darkHighest,
  );

  static final ThemeData light = _build(
    _lightScheme,
    AppColors.lightBackground,
  );
  static final ThemeData dark = _build(_darkScheme, AppColors.darkBackground);

  static ThemeData _build(ColorScheme scheme, Color background) {
    final isDark = scheme.brightness == Brightness.dark;

    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    final t = base.textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );
    final textTheme = t.copyWith(
      headlineMedium: t.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
      headlineSmall: t.headlineSmall?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
      ),
      titleLarge: t.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      titleMedium: t.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      bodyMedium: t.bodyMedium?.copyWith(height: 1.5),
      bodySmall: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.radius),
    );
    const buttonPadding = EdgeInsets.symmetric(
      horizontal: AppSizes.paddingM,
      vertical: 14,
    );

    final navBackground = isDark ? scheme.surface : AppColors.teal;
    final navIndicator = isDark
        ? AppColors.orange.withValues(alpha: 0.28)
        : AppColors.orange;
    final navIconSelected = isDark ? scheme.onSurface : AppColors.teal;
    final navLabelSelected = isDark ? scheme.onSurface : AppColors.cream;
    final navIdle = isDark
        ? scheme.onSurfaceVariant
        : AppColors.cream.withValues(alpha: 0.7);

    return base.copyWith(
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.teal,
        foregroundColor: AppColors.cream,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: AppColors.cream),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navBackground,
        elevation: 0,
        height: AppSizes.navBarHeight,
        indicatorColor: navIndicator,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? navIconSelected : navIdle);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
            color: selected ? navLabelSelected : navIdle,
          );
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.secondary,
          foregroundColor: scheme.onSecondary,
          elevation: 0,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.onSurface.withValues(alpha: 0.4)),
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.onSurface,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        prefixIconColor: scheme.onSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingM,
          vertical: AppSizes.paddingM,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: BorderSide(color: scheme.secondary, width: 2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? scheme.surface : AppColors.lightChip,
        side: BorderSide(
          color: isDark
              ? scheme.outlineVariant
              : AppColors.orange.withValues(alpha: 0.4),
        ),
        labelStyle: TextStyle(
          color: scheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: scheme.onSurface),
        deleteIconColor: scheme.onSurface,
        shape: const StadiumBorder(),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: isDark ? 0 : 3,
        shadowColor: AppColors.teal.withValues(alpha: 0.3),
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          side: isDark
              ? BorderSide(color: scheme.outlineVariant)
              : BorderSide.none,
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.teal,
        contentTextStyle: const TextStyle(color: AppColors.cream),
        shape: buttonShape,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.secondary,
      ),
    );
  }
}
