import 'package:flutter/material.dart';

class ThemeController extends ValueNotifier<ThemeMode> {
  // Singleton instance
  static final ThemeController _instance = ThemeController._internal();
  factory ThemeController() => _instance;

  ThemeController._internal() : super(ThemeMode.system);

  void toggleTheme(bool isDark) {
    value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  bool get isDarkMode {
    if (value == ThemeMode.system) {
      // Ideally getting system brightness needs context, or we rely on system
      // behaving correctly. For the toggle switch state in UI, if it's system,
      // we might default to false or try to detect.
      // For this simple implementation, if it's system, let's treat the toggle
      // as "off" or maybe we need a way to know.
      // Simpler: The toggle forces light or dark. Default is system.
      // Steps:
      // 1. App starts in System.
      // 2. Profile Page shows toggle off/on based on active brightness?
      // Let's implement `toggleTheme` to strictly switch between Light/Dark for simplicity of the switch.
      return value == ThemeMode.dark;
    }
    return value == ThemeMode.dark;
  }
}
