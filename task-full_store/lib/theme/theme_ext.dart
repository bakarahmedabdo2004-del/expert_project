import 'package:flutter/material.dart';
import 'app_theme.dart';

extension ThemeExt on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get cardColor    => Theme.of(this).colorScheme.surface;
  Color get bgColor      => Theme.of(this).scaffoldBackgroundColor;
  Color get borderColor  => Theme.of(this).colorScheme.outline;
  Color get textPrimary  => Theme.of(this).colorScheme.onSurface;
  Color get textSecondary => Theme.of(this).colorScheme.onSurfaceVariant;

  
  Color get primaryLightColor =>
      isDark ? AppTheme.darkPrimaryLight : AppTheme.primaryLight;
}