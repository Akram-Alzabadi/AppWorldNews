import 'package:flutter/material.dart';
import 'package:world_news/core/shared_widgets/custom_text.dart';
import 'package:world_news/core/thems/colors.dart';

class HomePageHeader extends StatelessWidget {
  const HomePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              textColor: AppColor.PrimaryColor,
              text: "Daily News",
              size: 22,
              fontfamily: null,
              textAlign: null,
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_outlined, size: 25),
            ),
          ],
        ),
        Divider(color: Colors.grey.shade300, thickness: 2),
      ],
    );
  }
}
