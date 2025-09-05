import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_order/constant/helper_size.dart';
import 'package:food_order/gen/assets.gen.dart';

class Home_page extends StatelessWidget {
  Home_page({super.key});

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    ResponsiveHelper responsive = ResponsiveHelper(context);
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: size * 0.09,
        child: AppBar(
          actions: [
            Padding(
              padding: responsive.scaledPaddingLTRB(20, 0, 50, 0),
              child: SvgPicture.asset(
                Assets.svg.user,
                width: responsive.screenWidth * 0.03,
                height: responsive.screenHeight * 0.03,
                color: Colors.white,
              ),
            ),
          ],

          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                Assets.svg.menuBurger,
                width: responsive.screenWidth * 0.037,
                height: responsive.screenHeight * 0.037,
                color: Colors.white,
              ),
              Image.asset(
                Assets.images.logoAppWhite.path,
                height: 57,
                width: 128,
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: responsive.scaledPaddingLTRB(10, 20, 10, 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(19),
                  child: Image.asset(
                    Assets.images.slider.path,
                    width: responsive.screenWidth,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
