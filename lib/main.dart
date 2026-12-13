import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:world_news/Test/Http/http.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/core/utils/size_config.dart';
import 'package:world_news/home_page/view/screen/home_page.dart';
import 'package:world_news/home_screen/view/screen/home_screen.dart';
import 'package:world_news/notifications/view/screen/notifications_page.dart';
import 'package:world_news/onboarding/view/screen/on_boarding_view.dart';
import 'package:world_news/search_page/view/screen/search_page.dart';
import 'package:world_news/splash_screen/view/screen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return GetMaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        fontFamily: 'TimesNewRoman',
        scaffoldBackgroundColor: AppColor.SocondColor,
      ),
      getPages: [
        GetPage(name: "/splashScreen", page: () => SplashScreen()),
        GetPage(name: "/onBoardingView", page: () => OnBoardingView()),
        GetPage(name: "/homePage", page: () => HomePage()),
        GetPage(name: "/homeScreen", page: () => HomeScreen()),
        GetPage(name: "/searchPage", page: () => SearchPage()),
        GetPage(name: "/notificationsPage", page: () => NotificationsPage()),
      ],
    );
  }
}
