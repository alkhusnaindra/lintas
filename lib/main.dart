import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lintas/core/router/app_router.dart';

import 'package:lintas/core/theme/theme_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController(),
      builder: (context, themeMode, _) {
        return MaterialApp.router(
          title: 'Lintas',
          themeMode: themeMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFFF3A44),
              background: Colors.white,
              surface: Colors.white,
            ),
            useMaterial3: true,
            scaffoldBackgroundColor: Colors.white,
            cardColor: Colors.white, // Explicitly set cardColor
            cardTheme: const CardThemeData(
              color: Colors.white,
              surfaceTintColor: Colors.transparent,
            ),
            textTheme: GoogleFonts.poppinsTextTheme(),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
            ),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFFF3A44),
              brightness: Brightness.dark,
              surface: const Color(0xFF1C1C1E),
              background: const Color(0xFF0D0D0D),
            ),
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(
              0xFF0D0D0D,
            ), // Deep Dark Background
            cardColor: const Color(0xFF1C1C1E),
            cardTheme: const CardThemeData(
              color: Color(0xFF1C1C1E),
              surfaceTintColor: Colors.transparent,
            ),
            textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF0D0D0D),
              surfaceTintColor: Colors.transparent,
              iconTheme: IconThemeData(color: Colors.white),
            ),
          ),
          routerConfig: appRouter,
        );
      },
    );
  }
}
