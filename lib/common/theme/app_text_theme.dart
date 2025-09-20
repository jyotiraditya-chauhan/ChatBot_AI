import 'package:flutter/material.dart';

class AppTextTheme {

  static const titelTheme = const TextStyle(
    fontSize: 30,
    fontFamily: "Urbanist",
    fontWeight: FontWeight.bold,
    // color: Colors.white
  );
  static const TextStyle mediumTheme = const TextStyle(
      fontSize: 15,
      fontFamily: "Urbanist-Bold",
      fontWeight: FontWeight.bold,
      color: Color.fromARGB(255, 72, 151, 151));
  static const TextStyle mediumThemeblack = const TextStyle(
      fontSize: 16,
      fontFamily: "Urbanist-Bold",
      fontWeight: FontWeight.w300,
      color: Colors.grey);
  static const TextStyle semiboldwhite = const TextStyle(
      fontSize: 15,
      fontFamily: "Urbanist-SemiBold",
      fontWeight: FontWeight.bold,
      color: Colors.white);
  static const TextStyle semiboldblack = const TextStyle(
    fontSize: 15, fontFamily: "Urbanist-SemiBold",
    //  color: Colors.white
  );
  static const TextStyle hinttext = const TextStyle(
      fontSize: 15, fontFamily: 'Urbanist-Medium', color: Color(0xFF8391A1));
}
