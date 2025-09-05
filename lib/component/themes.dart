import 'package:flutter/material.dart';
import 'package:food_order/constant/style_const.dart';
import 'package:food_order/res/colors_const.dart';

ThemeData appLightTheme() {
  return ThemeData(
    scaffoldBackgroundColor: ColorsConst.backgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsConst.bgappbarcolor,
      titleTextStyle: appbarTextStyle(),
      elevation: 0,
    ),
    brightness: Brightness.light,
    hintColor: ColorsConst.hinttextfield,
    textTheme: TextTheme(
      labelSmall: lblTextStyle(), //لیبل کادرهای متنی
      labelMedium: hintTextStyle(), //Hint ها
    ),
  );
}
