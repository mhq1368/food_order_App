import 'package:flutter/material.dart';
import 'package:food_order/main.dart';
import 'package:food_order/res/colors_const.dart';

class fontconst {
  fontconst._();
  static const String iranyekanmedium = "iryekanx_m";
  static const String iranyekanbold = "iryekanx_b";
  static const String iranyekanlight = "iryekanx_l";
}

TextStyle splashwellcomTextStyle = TextStyle(
  fontFamily: fontconst.iranyekanmedium,
  fontSize: ScreenConfig.scaledFontSize(13),
  color: ColorsConst.splashfontcolor,
);
TextStyle loadingTextStyle = TextStyle(
  fontFamily: fontconst.iranyekanbold,
  fontSize: ScreenConfig.scaledFontSize(11),
  color: ColorsConst.splashfontcolor,
);

// لیبل کادرهای متنی
TextStyle lblTextStyle() {
  return TextStyle(
    fontFamily: fontconst.iranyekanbold,
    fontSize: ScreenConfig.scaledFontSize(16),
    color: ColorsConst.lblcolor,
  );
}

//Hint ها
TextStyle hintTextStyle() {
  return TextStyle(
    fontFamily: fontconst.iranyekanmedium,
    fontSize: ScreenConfig.scaledFontSize(14),
    color: ColorsConst.hinttextfield,
  );
}

// Button Text Style
TextStyle btnTextStyle() {
  return TextStyle(
    fontFamily: fontconst.iranyekanbold,
    fontSize: ScreenConfig.scaledFontSize(14),
    color: ColorsConst.btntxtcolor,
  );
}

// AppBar Text Style
TextStyle appbarTextStyle() {
  return TextStyle(
    fontFamily: fontconst.iranyekanbold,
    fontSize: ScreenConfig.scaledFontSize(18),
    color: ColorsConst.titleappbarcolor,
  );
}
