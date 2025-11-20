import 'package:flutter/material.dart';
import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:safesteps/utils/constants.dart';
import 'package:safesteps/view/pages/audio_history_screen.dart';
import 'package:safesteps/view/pages/home_screen.dart';
import 'package:safesteps/view/pages/info_screen.dart';
import 'package:safesteps/view/pages/map_screen.dart';
import 'package:safesteps/view/pages/profile_screen.dart';

class InitScreen extends StatefulWidget {
  const InitScreen({super.key});

  @override
  State<InitScreen> createState() => _InitScreenState();
}

class _InitScreenState extends State<InitScreen> {
  int _selectedIndex = 0;

  void setIndex(index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<TabItem> items = [
    const TabItem(icon: Icons.home_outlined, title: "Home"),
    const TabItem(icon: Icons.safety_check, title: "Info"),
    const TabItem(icon: Icons.map, title: "Map"),
    const TabItem(icon: Icons.history, title: "History"),
    const TabItem(icon: Icons.supervised_user_circle_sharp, title: "Profile"),
  ];

  List pages = [
    const HomeScreen(),
     const SafetyTipsView(),
    const MapScreen(),
   const HistoryView(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomBarCreative(
          items: items,
          indexSelected: _selectedIndex,
          onTap: setIndex,
          backgroundColor: Colors.white,
          color: Colors.grey,
          borderRadius: BorderRadius.circular(30),
          top: 20,
          paddingVertical: 0,
          bottom: 20,
          colorSelected: AppColor.kprimaryColor),
    );
  }
}
