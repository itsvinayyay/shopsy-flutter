import 'package:flutter/material.dart';

final TextTheme lightTextTheme = TextTheme(
  headlineLarge: TextStyle(
    color: Colors.black,
    fontSize: 40,
    fontWeight: FontWeight.w700,
    fontFamily: 'Inter',
    height: 1.25,
  ),
  headlineMedium: TextStyle(
    color: Colors.black,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    fontFamily: 'Inter',
    height: 1.25,
  ),
  headlineSmall: TextStyle(
    color: Colors.black,
    fontSize: 24,
    fontFamily: 'Inter',
  ),

  bodyLarge: TextStyle(
    color: Colors.black,
    fontSize: 18,
    fontWeight: FontWeight.w900,
    fontFamily: 'Inter',
  ),

  bodyMedium: TextStyle(
    color: Colors.black,
    fontSize: 16,
    fontWeight: FontWeight.w900,
    fontFamily: 'Inter',
  ),
  bodySmall: TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontWeight: FontWeight.w900,
    fontFamily: 'Inter',
  ),
  labelLarge: TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontFamily: 'Inter',
  ),
);

final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.light(surface: Colors.white, primary: Colors.black),
  brightness: Brightness.light,
  textTheme: lightTextTheme,
);
