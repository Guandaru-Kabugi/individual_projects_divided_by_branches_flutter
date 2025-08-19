import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/expenses.dart';

var kDarColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 5, 99, 125),
);
void main() {
  runApp(
    MaterialApp(
        darkTheme: ThemeData.dark().copyWith(
          colorScheme: kDarColorScheme,
          scaffoldBackgroundColor: const Color(0xFF121212),
          appBarTheme: const AppBarTheme().copyWith(
            backgroundColor: kDarColorScheme.primary,
            foregroundColor: Colors.white,
            centerTitle: true,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kDarColorScheme.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
          cardTheme: const CardThemeData().copyWith(
            color: const Color.fromARGB(255, 184, 27, 27),
            surfaceTintColor: Colors.transparent,
            margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            elevation: 2,
          ),
          textTheme: ThemeData.dark().textTheme.copyWith(
            bodyLarge: const TextStyle(color: Colors.white),
            bodyMedium: const TextStyle(color: Colors.white70),
            titleLarge: const TextStyle(color: Colors.white),
          ),
        ),

      theme: ThemeData().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.deepPurple,
          secondary: Colors.amber,
        ),
        appBarTheme: const AppBarTheme().copyWith(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        scaffoldBackgroundColor: Colors.grey[200],
        cardTheme: const CardThemeData().copyWith(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 8.0,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
      ),
      // themeMode: ThemeMode.system,
      home: Expenses(),
    ),
  );
}