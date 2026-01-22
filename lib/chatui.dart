import 'package:classico/appbar_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class ChatUi extends StatefulWidget {
  @override
  State<ChatUi> createState() => _ChatUiState();
}

class _ChatUiState extends State<ChatUi> {
  bool isSearchOpen = false;

  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          isSearchOpen
              ? Padding(
            padding: EdgeInsets.only(
              left: ScreenWidth * 0.005,
              right: ScreenWidth * 0.010,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                top: ScreenHeight * 0.060,
                left: ScreenWidth * 0.028,
                right: ScreenWidth * 0.025,
              ),
              child: Container(
                height: ScreenHeight * 0.063,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    SizedBox(width: ScreenWidth * 0.025),
                    Icon(IconlyLight.search, color: Colors.white, size: 20),
                    SizedBox(width: ScreenWidth * 0.025),
                    Expanded(
                      child: TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Search....",
                          hintStyle: TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isSearchOpen = false;
                        });
                      },
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(Icons.close, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
              : AppBarJi(
            title: "Chats",
            leftIcon: Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: ScreenHeight * 0.023,
            ),
            extraRightIcon: Icon(
              IconlyLight.search,
              color: Colors.white,
              size: ScreenHeight * 0.023,
            ),
            onExtraRightTap: () {
              setState(() {
                isSearchOpen = true;
              });
            },
            rightIcon:Transform.translate(
             offset: Offset(3, -3),
              child:PopupMenuButton(
              padding: EdgeInsets.only(
                bottom: ScreenHeight* 0.030,
                left: ScreenWidth * 0.013
              ),
              elevation: 1,
              icon: Icon(
                IconlyLight.more_square,
                color: Colors.white,
                size: ScreenHeight * 0.023,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.wifi_tethering, color: Colors.black),
                      SizedBox(width: ScreenWidth * 0.025),
                      Text("Go Live"),
                    ],
                  ),
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.block, color: Colors.black),
                      SizedBox(width: ScreenWidth * 0.025),
                      Text("Blocked User"),
                    ],
                  ),
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.group, color: Colors.black),
                      SizedBox(width: ScreenWidth * 0.025),
                      Text("Group Chat"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
          SizedBox(height: ScreenHeight * 0.008),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: ScreenWidth * 0.048),
                child: Text(
                  'Now Active',
                  style: TextStyle(
                    fontSize: ScreenHeight * 0.016,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenHeight * 0.006),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: ScreenWidth * 0.048),
                    child: Container(
                      width: ScreenWidth * 0.164,
                      height: ScreenHeight * 0.083,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/images/user profile.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: ScreenHeight * 0.071,
                    left: ScreenWidth * 0.175,
                    child: Container(
                      height: ScreenHeight * 0.0100,
                      width: ScreenWidth * 0.020,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: ScreenHeight * 0.0250),
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: ScreenWidth * 0.048),
                child: Text(
                  'Message',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: ScreenHeight * 0.016,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          ListView(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            children: [
              ListTile(
                leading: CircleAvatar(
                  radius: 26,
                  backgroundImage: AssetImage('assets/images/user profile.jpg'),
                ),
                title: Text(
                  "Satyam Babu",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: ScreenWidth * 0.036,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text("hii"),
                trailing: Text(
                  "03:47 PM",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: ScreenWidth * 0.026,
                  ),
                ),
              ),
              ListTile(
                leading: CircleAvatar(
                  radius: 26,
                  backgroundImage: AssetImage('assets/images/photo.satyam.png'),
                ),
                title: Text(
                  "Satyam",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: ScreenWidth * 0.036,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text("hello"),
                trailing: Text(
                  "04:10 PM",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: ScreenWidth * 0.026,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
