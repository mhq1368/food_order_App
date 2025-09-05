import 'package:flutter/material.dart';
import 'package:food_order/constant/helper_size.dart';
import 'package:food_order/res/colors_const.dart';

class AppTextField extends StatelessWidget {
  final String lable;
  final String hint;
  TextEditingController controller;

  AppTextField({
    super.key,
    required this.lable,
    required this.hint,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper(context);
    return Padding(
      padding: responsive.scaledPaddingLTRB(20, 0, 20, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(lable, style: Theme.of(context).textTheme.labelSmall),
          SizedBox(height: responsive.screenHeight * 0.02),
          Container(
            padding: EdgeInsets.fromLTRB(0, 5, 25, 5),
            decoration: BoxDecoration(
              border: Border.all(color: ColorsConst.bordertextfield),
              borderRadius: BorderRadius.circular(10),
            ),

            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: Theme.of(context).textTheme.labelMedium,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
