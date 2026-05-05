import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      theme: isDarkMode ? _darkTheme : _lightTheme,
      home: HomeScreen(onThemeToggle: _toggleTheme, isDarkMode: isDarkMode),
    );
  }

  ThemeData get _lightTheme {
    return ThemeData(
      primaryColor: const Color(0xFFDC0A2D), // Pokémon red
      colorScheme: const ColorScheme.light(
        primary: Color(0xFFDC0A2D),
        secondary: Color(0xFF3B4CCA), // Pokémon blue
        surface: Color(0xFFF5F5F5),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFDC0A2D),
        foregroundColor: Colors.white,
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w500, // Medium
          color: Color(0xFFDC0A2D),
          fontFamily: 'PokemonFont',
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w500, // Medium
          color: Color(0xFF3B4CCA),
          fontFamily: 'PokemonFont',
        ),
        bodyLarge: TextStyle(
          fontWeight: FontWeight.w400, // Regular
          fontFamily: 'PokemonFont',
        ),
        bodyMedium: TextStyle(
          fontWeight: FontWeight.w400, // Regular
          fontFamily: 'PokemonFont',
        ),
      ),
    );
  }

  ThemeData get _darkTheme {
    return ThemeData.dark().copyWith(
      primaryColor: const Color(0xFFDC0A2D),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFDC0A2D),
        secondary: Color(0xFF3B4CCA),
        surface: Color(0xFF1E1E1E),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFDC0A2D),
        foregroundColor: Colors.white,
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w500, // Medium
          color: Colors.white, // Putih untuk kontras di dark mode
          fontFamily: 'PokemonFont',
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w500, // Medium
          color: Color(0xFF64B5F6), // Biru terang untuk dark mode
          fontFamily: 'PokemonFont',
        ),
        bodyLarge: TextStyle(
          fontWeight: FontWeight.w400, // Regular
          color: Colors.white, // Putih untuk body text
          fontFamily: 'PokemonFont',
        ),
        bodyMedium: TextStyle(
          fontWeight: FontWeight.w400, // Regular
          color: Colors.white, // Putih untuk body text
          fontFamily: 'PokemonFont',
        ),
      ),
    );
  }
}
