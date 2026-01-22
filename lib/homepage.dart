import 'package:classico/chatui.dart';
import 'package:classico/datingbody.dart';
import 'package:classico/gameui.dart';
import 'package:classico/matchesui.dart';
import 'package:classico/social.dart';
import 'package:classico/userprofile.dart';
import 'package:classico/videopage.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class DatingUI extends StatefulWidget {

  @override
  State<DatingUI> createState() => _DatingUIState();
}

class _DatingUIState extends State<DatingUI> {

  int SelectedIndex = 0;

  List Pages = [
    DatingBody(),
    MatchesUI(),
    ChatUi(),
    GamesUI(),
    VideoPage(),
    SocialUI(),
    UserProfile(),
  ];

  @override
  Widget build(BuildContext context) {

    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body:  Pages[SelectedIndex],
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: ScreenWidth*0.025, right: ScreenWidth*0.040, bottom: ScreenHeight*0.0100, top: ScreenHeight*0.0100),
        child: Container(
          height: ScreenHeight*0.09,
          width: ScreenWidth*0.80,
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade200.withOpacity(0.4),
            borderRadius: BorderRadius.circular(ScreenWidth*0.08),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.deepPurple,
            unselectedItemColor: Colors.deepPurple,
            selectedLabelStyle: TextStyle(color: Colors.white,fontSize: ScreenWidth*0.027, fontFamily: 'Poppins'),
            unselectedLabelStyle: TextStyle( color: Colors.deepPurple, fontSize: ScreenWidth*0.027, fontFamily: 'Poppins'),
            currentIndex: SelectedIndex,
            onTap: (index) {
              setState(() {
                SelectedIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 0 ? IconlyBold.home : IconlyLight.home, size: ScreenHeight*0.026,), label: "Home"),
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 1 ? IconlyBold.heart : IconlyLight.heart, size: ScreenHeight*0.026,), label: "Matches"),
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 2 ? IconlyBold.chat : IconlyLight.chat, size: ScreenHeight*0.026,), label: "Chat"),
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 3 ? IconlyBold.game : IconlyLight.game, size: ScreenHeight*0.026,), label: "Game"),
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 4 ? IconlyBold.video : IconlyLight.video, size: ScreenHeight*0.026,), label: "Video"),
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 5 ? IconlyBold.discovery : IconlyLight.discovery, size: ScreenHeight*0.026,), label: "Social"),
              BottomNavigationBarItem(icon: Icon( SelectedIndex == 6 ? IconlyBold.profile : IconlyLight.profile, size: ScreenHeight*0.026,), label: "Profile"),
            ],
          ),
        ),
      ),
    );
  }
}