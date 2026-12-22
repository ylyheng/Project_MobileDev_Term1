import 'package:flutter/material.dart';
import 'service/calendar_service.dart';
import 'ui/planner_page.dart';

void main() {
  runApp(const VeleaApp());
}

class VeleaApp extends StatelessWidget {
  final CalendarService? service;
  final DateTime? initialDate;

  const VeleaApp({
    super.key,
    this.service,
    this.initialDate,
  });

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF4F6F8F);
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
      surface: const Color(0xFFF6F7F9),
    );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFF6F7F9),
      canvasColor: const Color(0xFFF6F7F9),
    );

    return MaterialApp(
      title: 'Velea - Study Planner',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFF6F7F9),
          foregroundColor: const Color(0xFF1F2933),
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2933),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFFE6E8EC)),
          ),
          margin: EdgeInsets.zero,
        ),
        dividerColor: const Color(0xFFE6E8EC),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          labelStyle: const TextStyle(color: Color(0xFF6B7280)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD7DCE2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD7DCE2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: scheme.primary, width: 1.4),
          ),
        ),
      ),
      home: PlannerPage(
        service: service,
        initialDate: initialDate,
      ),
    );
  }
}
