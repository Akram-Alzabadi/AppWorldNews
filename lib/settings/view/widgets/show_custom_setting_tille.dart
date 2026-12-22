import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:world_news/core/shared_widgets/custom_text.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/core/utils/size_config.dart';
import 'package:world_news/settings/view/widgets/Setting_bottomSheet.dart';
import 'package:world_news/settings/view/widgets/custom_setting_tille.dart';

class ShowCustomSettingTille extends StatefulWidget {
  const ShowCustomSettingTille({super.key});

  @override
  _ShowCustomSettingTilleState createState() => _ShowCustomSettingTilleState();
}

class _ShowCustomSettingTilleState extends State<ShowCustomSettingTille> {
  bool SwitchStatus = false;
  String groupValue = "Language";
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSettingTille(
          isDiveder: true,
          icon: Icons.notifications_outlined,
          title: 'Notifications and Sounds',
          trailing: Switch(
            activeThumbColor: AppColor.PrimaryColor,
            activeTrackColor: AppColor.PrimaryColor_2,
            inactiveThumbColor: Colors.black,
            inactiveTrackColor: AppColor.greeColor,
            value: SwitchStatus,
            onChanged: (val) {
              setState(() {
                SwitchStatus = val;
              });
            },
          ),
        ),
        CustomSettingTille(
          isDiveder: true,
          icon: Icons.language_sharp,
          title: 'Language',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: TextButton.icon(
              onPressed: () {
                Get.bottomSheet(
                  Container(
                    padding: EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: AppColor.SocondColor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      border: Border.all(color: AppColor.greeColor, width: 0.5),
                    ),
                    width: double.infinity,
                    height: SizeConfig.defaultSize! * 17,
                    child: SettingBottomsheetLanguage(),
                  ),
                );
              },
              label: CustomText(
                textColor: Colors.black,
                text: "English",
                size: null,
                textAlign: null,
                fontfamily: null,
              ),
            ),
          ),
        ),
        //Themes
        CustomSettingTille(
          isDiveder: false,
          icon: Icons.color_lens_outlined,
          title: 'Theme',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: TextButton.icon(
              onPressed: () {
                Get.bottomSheet(
                  Container(
                    padding: EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: AppColor.SocondColor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      border: Border.all(color: AppColor.greeColor, width: 0.5),
                    ),
                    width: double.infinity,
                    height: SizeConfig.defaultSize! * 17,
                    child: SettingBottomsheetTheme(),
                  ),
                );
              },
              label: CustomText(
                textColor: Colors.black,
                text: "Light",
                size: null,
                textAlign: null,
                fontfamily: null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ShowCustomSettingTilleAccount extends StatefulWidget {
  const ShowCustomSettingTilleAccount({super.key});

  @override
  _ShowCustomSettingTilleAccountState createState() =>
      _ShowCustomSettingTilleAccountState();
}

class _ShowCustomSettingTilleAccountState
    extends State<ShowCustomSettingTilleAccount> {
  bool LoginWhithFaceID = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSettingTille(
          isDiveder: true,
          icon: Icons.lock_outline_rounded,
          title: 'Password',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_rounded),
            ),
          ),
        ),

        CustomSettingTille(
          isDiveder: true,
          icon: Icons.fingerprint,
          title: 'Login With finger ID',
          trailing: Switch(
            activeThumbColor: AppColor.PrimaryColor,
            activeTrackColor: AppColor.PrimaryColor_2,
            inactiveThumbColor: Colors.black,
            inactiveTrackColor: AppColor.greeColor,
            value: LoginWhithFaceID,
            onChanged: (val) {
              setState(() {
                LoginWhithFaceID = val;
              });
            },
          ),
        ),
        //3
        CustomSettingTille(
          isDiveder: true,
          icon: Icons.support_agent_rounded,
          title: 'Support',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_rounded),
            ),
          ),
        ),
        //4
        CustomSettingTille(
          isDiveder: true,
          icon: Icons.cleaning_services_rounded,
          title: 'Clear Cache',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_rounded),
            ),
          ),
        ),
        CustomSettingTille(
          isDiveder: true,
          icon: Icons.privacy_tip_outlined,
          title: 'Terms and Privacy Policy',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_rounded),
            ),
          ),
        ),
        CustomSettingTille(
          isDiveder: false,
          icon: Icons.logout_outlined,
          title: 'Logout',
          trailing: Directionality(
            textDirection: TextDirection.rtl,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_rounded),
            ),
          ),
        ),
      ],
    );
  }
}
