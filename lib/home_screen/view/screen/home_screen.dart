import 'package:flutter/material.dart';
import 'package:world_news/core/thems/colors.dart';
import 'package:world_news/home_page/view/screen/home_page.dart';
import 'package:world_news/notifications/view/screen/notifications_page.dart';
import 'package:world_news/settings/view/screen/setting_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int Curren_tIndex = 1;
  List WidgetList = [NotificationsPage(), HomePage(), SettingPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WidgetList[Curren_tIndex],
      backgroundColor: AppColor.SocondColor,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColor.SocondColor,
        selectedItemColor: AppColor.PrimaryColor,
        selectedFontSize: 15,
        unselectedItemColor: Colors.black,
        onTap: (val) {
          setState(() {
            Curren_tIndex = val;
          });
        },

        currentIndex: Curren_tIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home Page'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
