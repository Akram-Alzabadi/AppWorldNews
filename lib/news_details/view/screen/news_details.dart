import 'package:flutter/material.dart';
import 'package:world_news/core/utils/size_config.dart';
import 'package:world_news/news_details/view/widgets/news_details_header.dart';
import 'package:world_news/news_details/view/widgets/show_body_news_details.dart';

class NewsDetails extends StatefulWidget {
  final Map data;

  const NewsDetails({super.key, required this.data});

  @override
  State<NewsDetails> createState() => _NewsDetailsState();
}

class _NewsDetailsState extends State<NewsDetails> {
  @override
  Widget build(BuildContext context) {
  //   return Scaffold(
  //     body: Container(
  //       child: Padding(
  //         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 30),
  //         child: Column(
  //           children: [
  //             // SizedBox(height: SizeConfig.defaultSize! * 0.5),
  //             NewsDetailsHeader(),
  //             SizedBox(height: SizeConfig.defaultSize! * 0.5),  
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
   return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
          child: Column(
            children: [
              NewsDetailsHeader(),
              SizedBox(height: SizeConfig.defaultSize! * 0.5),
              Expanded(
                child: ShowBodyNewsDetails(data: widget.data),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:world_news/core/shared_widgets/custom_text.dart';
// import 'package:world_news/core/thems/colors.dart';
// import 'package:world_news/home_page/view/widgets/custom_show_imag.dart';

// class NewsDetails extends StatefulWidget {
//   final Map data;

//   const NewsDetails({super.key, required this.data});

//   @override
//   State<NewsDetails> createState() => _NewsDetailsState();
// }

// class _NewsDetailsState extends State<NewsDetails> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: CustomText(
//           textColor: AppColor.PrimaryColor,
//           text: "News Details",
//           size: 18,
//           textAlign: null,
//           fontfamily: null,
//         ),
//         actions: [
//           IconButton(onPressed: () {}, icon: Icon(Icons.g_translate)),
//           IconButton(onPressed: () {}, icon: Icon(Icons.bookmarks_outlined)),
//           IconButton(onPressed: () {}, icon: Icon(CupertinoIcons.share)),
//         ],
//       ),

//       body: ListView(
//         padding: EdgeInsets.all(14),
//         children: [
//           Hero(
//             tag: widget.data['time'],
//             child: CustomShowImag(
//               imgUrl: widget.data['img'],
//             ),
//           ),
//           SizedBox(height: 20),
//           CustomText(
//             textColor: AppColor.PrimaryColor,
//             text: widget.data['title'],
//             size: 18,
//             textAlign: null,
//             fontfamily: null,
//           ),
//           SizedBox(height: 10),
//           CustomText(
//             textColor: Colors.black,
//             text: widget.data['des'],
//             size: 16,
//             textAlign: null,
//             fontfamily: null,
//           ),
//         ],
//       ),
//     );
//   }
// }
