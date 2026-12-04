import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hiddify/core/theme/app_theme_mode.dart';
import 'package:hiddify/core/theme/theme_extensions.dart';

class AppTheme {
  AppTheme(this.mode, this.fontFamily);
  final AppThemeMode mode;
  final String fontFamily;

  // 🎨 Премиальная палитра
  static const Color _seedAccent = Color(0xFF4D8CFF); // яркий неоновый акцент
  static const Color _background = Color(0xFF0B0E14); // глубокий фон
  static const Color _surfaceLowest = Color(0xFF070A10);
  static const Color _surfaceLow = Color(0xFF0F141C);
  static const Color _surfaceCard = Color(0xFF151A24); // карточки
  static const Color _surfaceHigh = Color(0xFF1B2130);
  static const Color _surfaceHighest = Color(0xFF222A3A);
  static const Color _border = Color(0xFF2A3242); // лёгкая обводка
  static const Color _borderSubtle = Color(0xFF1E2533);
  static const Color _onSurface = Color(0xFFE8EBF2);
  static const Color _onSurfaceVariant = Color(0xFF9AA3B5);

  ThemeData lightTheme(ColorScheme? lightColorScheme) {
    final ColorScheme scheme = lightColorScheme ?? ColorScheme.fromSeed(seedColor: _seedAccent);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: fontFamily,
      extensions: const <ThemeExtension<dynamic>>{ConnectionButtonTheme.light},
    );
  }

  ThemeData darkTheme(ColorScheme? darkColorScheme) {
    final ColorScheme scheme = darkColorScheme ??
        ColorScheme.fromSeed(
          seedColor: _seedAccent,
          brightness: Brightness.dark,
        ).copyWith(
          surface: _background,
          surfaceContainerLowest: _surfaceLowest,
          surfaceContainerLow: _surfaceLow,
          surfaceContainer: _surfaceCard,
          surfaceContainerHigh: _surfaceHigh,
          surfaceContainerHighest: _surfaceHighest,
          onSurface: _onSurface,
          onSurfaceVariant: _onSurfaceVariant,
          outline: _border,
          outlineVariant: _borderSubtle,
          surfaceTint: Colors.transparent,
        );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: mode.trueBlack ? Colors.black : scheme.surface,
      fontFamily: fontFamily,
      extensions: const <ThemeExtension<dynamic>>{ConnectionButtonTheme.light},
    );
  }

  CupertinoThemeData cupertinoThemeData(bool sysDark, ColorScheme? lightColorScheme, ColorScheme? darkColorScheme) {
    final bool isDark = switch (mode) {
      AppThemeMode.system => sysDark,
      AppThemeMode.light => false,
      AppThemeMode.dark => true,
      AppThemeMode.black => true,
    };
    final def = CupertinoThemeData(brightness: isDark ? Brightness.dark : Brightness.light);

    final defaultMaterialTheme = isDark ? darkTheme(darkColorScheme) : lightTheme(lightColorScheme);
    return MaterialBasedCupertinoThemeData(
      materialTheme: defaultMaterialTheme.copyWith(
        cupertinoOverrideTheme: def.copyWith(
          textTheme: CupertinoTextThemeData(
            textStyle: def.textTheme.textStyle.copyWith(fontFamily: fontFamily),
            actionTextStyle: def.textTheme.actionTextStyle.copyWith(fontFamily: fontFamily),
            navActionTextStyle: def.textTheme.navActionTextStyle.copyWith(fontFamily: fontFamily),
            navTitleTextStyle: def.textTheme.navTitleTextStyle.copyWith(fontFamily: fontFamily),
            navLargeTitleTextStyle: def.textTheme.navLargeTitleTextStyle.copyWith(fontFamily: fontFamily),
            pickerTextStyle: def.textTheme.pickerTextStyle.copyWith(fontFamily: fontFamily),
            dateTimePickerTextStyle: def.textTheme.dateTimePickerTextStyle.copyWith(fontFamily: fontFamily),
            tabLabelTextStyle: def.textTheme.tabLabelTextStyle.copyWith(fontFamily: fontFamily),
          ).copyWith(),
          barBackgroundColor: def.barBackgroundColor,
          scaffoldBackgroundColor: def.scaffoldBackgroundColor,
        ),
      ),
    );
  }
}