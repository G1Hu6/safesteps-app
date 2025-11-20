import 'package:flutter/material.dart';

class CustomTextTheme {
  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: const TextStyle().copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(25, 33, 38, 1)),
    headlineMedium: const TextStyle().copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(25, 33, 38, 1)),
    titleLarge: const TextStyle().copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: const Color.fromRGBO(25, 33, 38, 1)),
    titleMedium: const TextStyle().copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(25, 33, 38, 1)),
    titleSmall: const TextStyle().copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: const Color.fromRGBO(125, 132, 141, 1)),
    bodyLarge: const TextStyle().copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: const Color.fromRGBO(25, 33, 38, 1)),
    bodyMedium: const TextStyle().copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: const Color.fromRGBO(125, 132, 141, 1)),
    bodySmall: const TextStyle().copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: const Color.fromARGB(243, 113, 114, 114)),
    labelLarge: const TextStyle().copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    labelMedium: const TextStyle().copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: const Color.fromARGB(243, 113, 114, 114)),
  );
  static TextTheme darkTextTheme = TextTheme(
    headlineLarge: const TextStyle().copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    headlineMedium: const TextStyle().copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    titleLarge: const TextStyle().copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    titleMedium: const TextStyle().copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    titleSmall: const TextStyle().copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    bodyLarge: const TextStyle().copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    bodyMedium: const TextStyle().copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: const Color.fromRGBO(255, 255, 255, 1)),
    bodySmall: const TextStyle().copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: const Color.fromARGB(255, 255, 255, 255)),
    labelLarge: const TextStyle().copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: const Color.fromRGBO(0, 0, 0, 1)),
  );
}
