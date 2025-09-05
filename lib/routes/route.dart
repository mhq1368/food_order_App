import 'package:flutter/material.dart';
import 'package:food_order/Screen/home_screen.dart';
import 'package:food_order/Screen/splash_screen.dart';
import 'package:food_order/routes/names.dart';

Map<String, WidgetBuilder> appRoutes = {
  ScreenNames.root: (context) => const SplashScreen_View(),
  ScreenNames.home: (context) => Home_page(),
};
