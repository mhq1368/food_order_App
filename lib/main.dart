import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:food_order/component/themes.dart';
import 'package:food_order/constant/helper_size.dart';
import 'package:food_order/routes/names.dart';
import 'package:food_order/routes/route.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

// گرفتن و ذخیره کردن اندازه صفحه نمایش کاربر
class ScreenConfig {
  static late double scale;

  static void init(BuildContext context) {
    final rh = ResponsiveHelper(context);
    scale = rh.scale;
  }

  static double scaledFontSize(double baseFontSize) => baseFontSize * scale;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the roo`t of your application.
  @override
  Widget build(BuildContext context) {
    ScreenConfig.init(context); // استفاده از context کل صفحه نمایش گوشی کاربر
    return MaterialApp(
      // راست چین کردن اپلیکیشن
      supportedLocales: const [Locale('fa')],
      locale: const Locale('fa'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: appLightTheme(),
      debugShowCheckedModeBanner: false,
      title: 'اپلیکیشن شالوفود',
      initialRoute: ScreenNames.root,
      routes: appRoutes,
      // home: Home_page(),
    );
  }
}
