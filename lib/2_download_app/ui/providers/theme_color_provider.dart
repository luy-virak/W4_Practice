import 'package:flutter/material.dart';

enum ThemeColor {
  blue(color: Color.fromARGB(255, 34, 118, 229)),
  green(color: Color.fromARGB(255, 229, 158, 221)),
  pink(color: Color.fromARGB(255, 156, 202, 8));

  const ThemeColor({required this.color});

  final Color color;
  Color get backgroundColor => color.withAlpha(100);
}

/// Global theme state.
///
/// Using a [ChangeNotifier] allows every screen/widget to observe theme changes
/// via [ListenableBuilder] (Observer pattern).
class ThemeColorProvider extends ChangeNotifier {
  ThemeColor _currentThemeColor = ThemeColor.blue;

  ThemeColor get current => _currentThemeColor;

  void setTheme(ThemeColor value) {
    if (value == _currentThemeColor) return;
    _currentThemeColor = value;
    notifyListeners();
  }
}

/// A single global instance (simple for this practice).
final ThemeColorProvider themeColorProvider = ThemeColorProvider();
