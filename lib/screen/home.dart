import 'package:flutter/material.dart';
import 'package:instagramclone/screen/instagram_screen.dart';
import 'package:instagramclone/screen/profile.dart';
import 'package:instagramclone/widgetsfixos/appBar_Instagram.dart';
import 'package:instagramclone/widgetsfixos/bottom_navigation_instagram.dart';


class Home extends StatefulWidget{
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home>{


  @override
  void initState() {
    _currentIndex = 0;
  }

  List<Widget> _screens = [
    InstagramScreen(),
    Placeholder(),
    Placeholder(),
    Placeholder(),
    Profile(),
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppbarInstagram(),

      body: _screens[_currentIndex],

      bottomNavigationBar: BottomNavigationInstagram(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),

    );
  }

}