import 'package:flutter/material.dart';

ThemeData get getThemeDataLight => ThemeData(
  appBarTheme: const AppBarTheme(
    titleTextStyle: TextStyle(color: Colors.white),
    backgroundColor: Colors.black,
    iconTheme: IconThemeData(color: Colors.white),
  ),
);
