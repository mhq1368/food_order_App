import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/constant/helper_size.dart';
import 'package:food_order/constant/style_const.dart';
import 'package:food_order/res/colors_const.dart';

class AppButtonStyle extends StatelessWidget {
  final String btntxt;
  final String icon;
  final double width;
  final double height;
  const AppButtonStyle({
    super.key,
    required this.btntxt,
    required this.icon,
    this.width = double.infinity,
    this.height = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    ResponsiveHelper responsive = ResponsiveHelper(context);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: ColorsConst.backgroundColor,
        borderRadius: BorderRadius.circular(8.0),
        border: BoxBorder.all(color: ColorsConst.bordertextfield, width: 0.2),
        boxShadow: [
          BoxShadow(
            color: ColorsConst.shadowColor,
            blurRadius: 15.0,
            offset: const Offset(1, 2),
            blurStyle: BlurStyle.inner,
            spreadRadius: .5,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: responsive.screenWidth,
            height: responsive.screenHeight * 0.03,
            color: ColorsConst.primaryColor,
          ),
          SizedBox(width: 10),
          Text(btntxt, style: btnTextStyle()),
        ],
      ),
    );
  }
}
