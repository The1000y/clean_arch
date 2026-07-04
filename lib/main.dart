import 'package:clean_arch/config/di/di.dart';
import 'package:clean_arch/core/global/app_themes/dark_app_theme.dart';

import 'package:clean_arch/feature/home/presentation/view/home_screen.dart';
import 'package:flutter/material.dart';

void main() {

  configureDependencies();
  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getThemeDataDark,

      home: HomeScreen(),
    );
  }
}
