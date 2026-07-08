
import 'package:clean_arch/config/di/di.dart';
import 'package:clean_arch/core/constances/ui_strings/ui_string.dart';
import 'package:clean_arch/feature/home/presentation/view_model/home_view_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeViewModel homeViewModel = getIt.get<HomeViewModel>();

    homeViewModel.getProduct();
    homeViewModel.getCategory();

    return Scaffold(body: Center(child: Text(UiString.appName)));
  }
}

//handle state
