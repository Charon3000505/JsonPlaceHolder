import 'package:flutter/material.dart';
import 'package:jsonplaceholder/pages/home_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const _paper = Color(0xFFF4EBD8);
  static const _ink = Color(0xFF28231E);
  static const _rust = Color(0xFFB94E35);
  static const _teal = Color(0xFF39766E);
  static const _mustard = Color(0xFFE0B44F);
  static const _line = Color(0xFFD4C8B2);

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.light(
      primary: _rust,
      onPrimary: _paper,
      secondary: _teal,
      onSecondary: _paper,
      tertiary: _mustard,
      onTertiary: _ink,
      error: const Color(0xFFAC3C32),
      onError: Colors.white,
      surface: _paper,
      onSurface: _ink,
      outline: _line,
      outlineVariant: _line,
    );

    return MaterialApp(
      title: 'JSONPlaceholder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: _paper,
        fontFamily: 'monospace',
        appBarTheme: const AppBarTheme(
          backgroundColor: _ink,
          foregroundColor: _paper,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          color: _paper,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: const BorderSide(color: _line, width: 1.5),
          ),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: _paper,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
            side: const BorderSide(color: _ink, width: 2),
          ),
        ),
        checkboxTheme: CheckboxThemeData(
          side: const BorderSide(color: _ink, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: _rust,
          linearTrackColor: _line,
        ),
      ),
      home: const HomePages(),
    );
  }
}
