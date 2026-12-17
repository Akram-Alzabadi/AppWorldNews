import 'package:flutter/material.dart';
import 'package:world_news/core/shared_widgets/custom_text.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/core/utils/size_config.dart';

class HomePageViewItem extends StatelessWidget {
  const HomePageViewItem({
    super.key,
    this.image,
    this.TitelText,
    this.TimText,
    this.CategoryText,
  });

  final String? image;
  final String? TitelText;
  final String? TimText;
  final String? CategoryText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // CustomShowImag(imgUrl: (image!)),
        // const VerticalSpace(15),
        SizedBox(
          // height: SizeConfig.defaultSize!*25,

          // Image.asset(image!)
        ),

        SizedBox(height: 240),
        CustomMasterText(
          textColor: Colors.black,
          text: TitelText!,
          size: 19,
          weight: FontWeight.bold,
          textAlign: TextAlign.start,
        ),

        Row(
          children: [
            SizedBox(height: SizeConfig.defaultSize! * 2.5),
            CustomText(
              // text: "20 min age | ",
              text: TimText!,
              textColor: const Color.fromARGB(157, 0, 0, 0),
              size: 10,
              fontfamily: 'Poppins',
              textAlign: TextAlign.center,
            ),
            CustomText(
              text: CategoryText!,
              textColor: AppColor.PrimaryColor_3,
              size: 10,
              fontfamily: 'Poppins',
              textAlign: TextAlign.center,
            ),
          ],
        ),

        // CustomText(
        //   text:TimText!,
        //   textColor: Colors.black ,
        //   size: null,
        //   fontfamily: null,
        //   textAlign: null,

        // ),
        // CustomText(
        //   text:TitelText!,
        //   textColor: Colors.black ,
        //   size: null,
        //   fontfamily: null,
        //   textAlign: null,

        // ),
        //   title!,
        // style: TextStyle(
        //   fontSize: 20,
        //   fontWeight:
        //   FontWeight.w400,
        //   color: const Color(0xff2f2e41),
        // textAlign: TextAlign.center,
        // const VerticalSpace(1),
        // Text(subtitle!,
        //   style: TextStyle(
        //     fontSize: 15,
        //     color: const Color(0xff78787c),
        //      fontWeight: FontWeight.w900,
        //   ),
        //   textAlign: TextAlign.center,
        // )
      ],
    );
  }
}
