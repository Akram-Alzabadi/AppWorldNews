import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/core/utils/size_config.dart';

class SettingBottomsheetLanguage extends StatefulWidget {
  SettingBottomsheetLanguage({Key? key}) : super(key: key);

  @override
  _SettingBottomsheetLanguageState createState() =>
      _SettingBottomsheetLanguageState();
}

class _SettingBottomsheetLanguageState
    extends State<SettingBottomsheetLanguage> {
  String groupValue = "Language";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: Text("Choose Language:", style: TextStyle(fontSize: 18)),
            ),
            Container(
              child: Column(
                children: [
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Column(
                      children: [
                        RadioListTile(
                          activeColor: AppColor.PrimaryColor,
                          radioSide: BorderSide(
                            color: AppColor.PrimaryColor_2,
                            width: 1.7,
                          ),
                          value: "en",
                          title: Padding(
                            padding: EdgeInsets.only(right: 230),
                            child: Text(
                              "English",
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                        ),
                        //Arabic
                        RadioListTile(
                          activeColor: AppColor.PrimaryColor,
                          value: "ar",
                          title: Padding(
                            padding: EdgeInsets.only(right: 235),
                            child: Text(
                              "Arabic",
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                          radioSide: BorderSide(
                            color: AppColor.PrimaryColor_2,
                            width: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingBottomsheetTheme extends StatefulWidget {
  SettingBottomsheetTheme({Key? key}) : super(key: key);

  @override
  // _SettingBottomsheetTheme createState() => _SettingBottomsheetTheme();
  _SettingBottomsheetTheme createState() => _SettingBottomsheetTheme();
}

class _SettingBottomsheetTheme extends State<SettingBottomsheetTheme> {
  String groupValue = "Language";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: Text("Choose Themes:", style: TextStyle(fontSize: 18)),
            ),
            Container(
              child: Column(
                children: [
                  TextButton(
                    onPressed: () {
                      // Get.changeThemeMode(ThemeMode.light);
                      // Get.back();
                    },
                    child: Text(
                      "Light Theme",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Get.changeThemeMode(ThemeMode.dark);
                      // Get.back();
                    },
                    child: Text(
                      "Dark Theme",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
