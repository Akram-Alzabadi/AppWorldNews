import 'package:flutter/material.dart';
import 'package:world_news/core/shared_widgets/custom_text.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/home_page/view/widgets/custom_show_imag.dart';

class ShowBodyNewsDetails extends StatefulWidget {
  final Map data;
  const ShowBodyNewsDetails({super.key, required this.data});

  @override
  _ShowBodyNewsDetailsState createState() => _ShowBodyNewsDetailsState();
}

class _ShowBodyNewsDetailsState extends State<ShowBodyNewsDetails> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Hero(
          tag: widget.data['time'],

          child: SizedBox(
            height:230,
            child: CustomShowImag(imgUrl: widget.data['img']),
            // decoration: BoxDecoration(
            //   borderRadius: BorderRadius.circular(10),
            //   image: DecorationImage(
            //     image: AssetImage(widget.data['img']),
            //     fit: BoxFit.cover,
            //   ),
            // ),
          ),
        ),
        SizedBox(height: 20),
        CustomText(
          textColor: AppColor.PrimaryColor,
          text: widget.data['title'],
          size: 18,
          textAlign: null,
          fontfamily: null,
        ),
        SizedBox(height: 10),
        CustomText(
          textColor: Colors.black,
          text: widget.data['des'],
          size: 16,
          textAlign: null,
          fontfamily: null,
        ),
      ],
    );
  }
}
