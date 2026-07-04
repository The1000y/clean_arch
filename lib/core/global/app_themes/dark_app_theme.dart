import 'package:clean_arch/core/constances/app_colors/app_colors_dark.dart';
import 'package:flutter/material.dart';

ThemeData get getThemeDataDark => ThemeData(
  appBarTheme: const AppBarTheme(
    titleTextStyle: TextStyle(color: Colors.white),
    backgroundColor: Colors.black,
    iconTheme: IconThemeData(color: Colors.white),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      side: BorderSide(color: Colors.black, width: 2.0),

      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 19.0),
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    ),
  ),

  switchTheme: SwitchThemeData(thumbColor: WidgetStateProperty.all(Colors.red)),
  textTheme: myThextTheme(),
);

TextTheme myThextTheme() {
  return TextTheme(
    bodyLarge: TextStyle(
      color: AppColorsDark.primaryColor, // hard coded
      fontSize: 40,
    ),
    titleLarge: TextStyle(color: Colors.yellow, fontSize: 60),
  );
}
