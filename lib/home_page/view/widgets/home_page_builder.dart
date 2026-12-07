import 'package:flutter/material.dart';
import 'package:world_news/core/shared_widgets/custom_text.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/core/utils/size_config.dart';
import 'package:world_news/home_page/view/widgets/custom_show_imag.dart';
import 'package:world_news/news_details/view/screen/news_details.dart';

class HomePageBuilder extends StatefulWidget {
  final Map data;

  const HomePageBuilder({super.key, required this.data});

  @override
  State<HomePageBuilder> createState() => _HomePageBuilderState();
}

class _HomePageBuilderState extends State<HomePageBuilder> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => NewsDetails(data: widget.data),
          ),
        );
      },
      child: Container(
        height: SizeConfig.defaultSize! * 12,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Row(
          children: [
            Expanded(
              child: Hero(
                tag: widget.data['time'],
                child: Container(
                  margin: EdgeInsets.fromLTRB(5, 0, 0, 0),
                  height: SizeConfig.defaultSize! * 11,

                    child:   CustomShowImag(imgUrl: widget.data['img'], fit: BoxFit.cover,),
                  // decoration: BoxDecoration(
                  //   border: Border.all(color: AppColor.greeColor),
                  //   borderRadius: BorderRadius.circular(10),
                  //   image: DecorationImage(
                  //     image: AssetImage(widget.data['img']),
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      textColor: Colors.black,
                      text: widget.data['title'],
                      size: 16,
                      fontfamily: null,
                      textAlign: null,
                    ),
                    SizedBox(height: 10),
                    CustomText(
                      textColor: Colors.black,
                      text: widget.data['des'],
                      size: 14,
                      fontfamily: null,
                      textAlign: null,
                    ),
                    CustomText(
                      textColor: AppColor.PrimaryColor,
                      text: widget.data['time'].toString().split(" ")[0],
                      size: 14,
                      fontfamily: null,
                      textAlign: null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
