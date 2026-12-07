import 'package:flutter/material.dart';
import 'package:world_news/core/shared_widgets/custom_text.dart';
import 'package:world_news/core/thems/colors.dart';

class HomeScreenHeader extends StatelessWidget {
  const HomeScreenHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              textColor: AppColor.PrimaryColor,
              text: "Setting",
              size: 22,
              fontfamily: null,
              textAlign: null,
            ),
           
          ],
        ),
        Divider(color: Colors.grey.shade300, thickness: 2),
      ],
    );
  }
}
