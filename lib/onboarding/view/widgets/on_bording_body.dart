import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:world_news/core/shared_widgets/custom_buttons.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/core/utils/size_config.dart';
import 'package:world_news/onboarding/view/widgets/custom_indicator.dart';
import 'package:world_news/onboarding/view/widgets/custom_page_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  PageController? pageController;

  @override
  void initState() {
    pageController = PageController(initialPage: 0)
      ..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      color: AppColor.SocondColor,
      child: Stack(
        children: [
          CustomPageView(pageController: pageController),

          //الخاصه ب skip
          Visibility(
            visible: pageController!.hasClients
                ? (pageController?.page == 0 ? false : true)
                : false,
            child: Positioned(
              top: SizeConfig.defaultSize! * 8.5,
              right: SizeConfig.defaultSize! * 1,
              child: TextButton(
                onPressed: () {
                  if (pageController!.page! > 0) {
                    pageController?.previousPage(
                      duration: Duration(milliseconds: 450),
                      curve: Curves.easeIn,
                    );
                  }
                },
                child: Text(
                  'Back',
                  style: TextStyle(fontSize: 15, color: AppColor.PrimaryColor),
                  textAlign: TextAlign.left,
                ),
              ),
            ),
          ),

          //الخاصه ب الثلاث النقط
          Positioned(
            right: 0,
            left: 0,
            bottom: SizeConfig.defaultSize! * 20,
            child: CustomIndicator(
              doIndex: pageController!.hasClients ? pageController?.page : 0,
            ),
          ),
          //استدعاء الزر وتعديل عليه التنسيقات
          Positioned(
            //خاصه بالزر
            left: SizeConfig.defaultSize! * 11,
            right: SizeConfig.defaultSize! * 11,
            bottom: SizeConfig.defaultSize! * 6,
            child: CustomGeneralButton(
              onTaop: () async {
                if (pageController!.page! < 4) {
                  pageController?.nextPage(
                    duration: Duration(milliseconds: 450),
                    curve: Curves.easeIn,
                  );
                } else {
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setBool("isSeen", true);
                  Get.offNamed("/homeScreen");
                }
              },
              text: pageController!.hasClients
                  ? (pageController?.page == 4 ? 'Get Started' : 'Next')
                  : 'Next',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
