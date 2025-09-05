import 'package:flutter/material.dart';
import 'package:food_order/constant/helper_size.dart';
import 'package:food_order/constant/style_const.dart';
import 'package:food_order/res/txt_const.dart';
import 'package:food_order/gen/assets.gen.dart';
import 'package:food_order/res/colors_const.dart';
import 'package:food_order/component/myloading.dart';
import 'package:food_order/routes/names.dart';

class SplashScreen_View extends StatelessWidget {
  const SplashScreen_View({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper(context);
    // رفتن به صفحه اصلی بعد از 2 ثانیه
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 2));
      if (!context.mounted) return;
      Navigator.of(context).pushReplacementNamed(ScreenNames.home);
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [ColorsConst.primaryColor, ColorsConst.secondaryColor2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              // borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: responsive.screenHeight * 0.2),
                  child: Image.asset(
                    Assets.images.logoApp.path,
                    height: 200,
                    width: double.infinity,
                  ),
                ),
                SizedBox(height: responsive.screenHeight * 0.05),
                Text(
                  StringsConst.splashtDiscription,
                  style: splashwellcomTextStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: responsive.screenHeight * 0.14),
                mainLoading(responsive.screenHeight * 0.9),
                SizedBox(height: responsive.screenHeight * 0.04),
                Text(
                  StringsConst.loadingsplash,
                  // textDirection: TextDirection.rtl,
                  style: loadingTextStyle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
