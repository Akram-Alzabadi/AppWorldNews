import 'package:flutter/material.dart';
import 'package:world_news/core/thems/colors.dart';

class CustomShowImag extends StatelessWidget {
  final String imgUrl;
  final BoxFit? fit;
  const CustomShowImag({super.key, required this.imgUrl, this.fit});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.greeColor),
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(
          image: AssetImage(imgUrl),
          fit: fit ?? BoxFit.fill,
        ),
      ),
    );
  }
}
