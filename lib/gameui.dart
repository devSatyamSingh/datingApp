import 'package:classico/appbar_widget.dart';
import 'package:classico/interestspage.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:iconly/iconly.dart';

class GamesUI extends StatefulWidget {

  @override
  State<GamesUI> createState() => _GamesUIState();
}

void showGameDialog(BuildContext context, String gameName) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        child: Container(
          height: 300,
          width: 310,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                gameName,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 21,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Create or Join a Room",
                style: TextStyle(color: Colors.grey, fontFamily: 'Poppins'),
              ),
              SizedBox(height: 20),
              Container(
                height: 48,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.only(topRight: Radius.circular(22), bottomLeft: Radius.circular(22)),
                ),
                child: Center(
                  child: Text(
                    "Create Room",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 48,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(22), bottomRight: Radius.circular(22)),
                ),
                child: Center(
                  child: Text(
                    "Join Room",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.close, color: Colors.grey,)
              ),
            ],
          ),
        ),
      );
    },
  );
}


class _GamesUIState extends State<GamesUI> {
  final List<Map<String, String>> gameList = [
    {
      "title": "Tic Tac Toe",
      "subtitle": "Quick fun together",
      "button": "Play with Partner",
      "image": "assets/images/tic.jpg"
    },
    {
      "title": "Chess",
      "subtitle": "Challenge your love",
      "button": "Strategy Battle",
      "image": "assets/images/chess.jpg"
    },
    {
      "title": "Ludo",
      "subtitle": "Fun for everyone",
      "button": "With Friends",
      "image": "assets/images/ludo.jpg"
    },
    {
      "title": "Carrom",
      "subtitle": "Classic board fun",
      "button": "Strike & Win",
      "image": "assets/images/carrom.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {

    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: ScreenWidth * 0.005,
              right: ScreenWidth * 0.004,
            ),
            child: AppBarJi(
              title: "Games",
              leftIcon: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> Interests()));
                },
                child: Icon(
                  IconlyBold.arrow_left,
                  size: ScreenHeight * 0.025,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: ScreenHeight*0.020),
          Padding(
            padding: EdgeInsets.only(left: ScreenWidth*0.049),
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: ScreenHeight*0.053,
                      width: ScreenWidth*0.115,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.deepPurple,
                      ), child: Icon(Icons.videogame_asset, color: Colors.white, size: ScreenHeight*0.024),
                    ),
                    Positioned(
                      left: ScreenWidth*0.150,
                      top: ScreenHeight*0.001,
                      child: Text(
                        "Ready to Play?",
                        style: TextStyle(
                            fontSize: ScreenHeight*0.022, fontWeight: FontWeight.w500, fontFamily: 'Poppins'),
                      ),
                    ),
                    Positioned(
                      top: ScreenHeight*0.035,
                      left: ScreenWidth*0.150,
                      child: Text(
                        "Choose a game & challenge your partner",
                        style: TextStyle(color: Colors.grey, fontSize: ScreenHeight*0.013, fontFamily: 'Poppins'),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenHeight*0.05),
          GridView.builder(
            padding: EdgeInsets.only(right: ScreenWidth*0.050, left: ScreenWidth*0.030),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: gameList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: ScreenWidth*0.029, // width
              crossAxisSpacing: ScreenHeight*0.0125, // height
              childAspectRatio: MediaQuery.of(context).size.width / (MediaQuery.of(context).size.height * 0.62),
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  showGameDialog(context, gameList[index]["title"]!);
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                        image: AssetImage(gameList[index]["image"]!),
                        fit: BoxFit.cover),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Spacer(),
                        Text(
                          gameList[index]["title"]!,
                          style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins',
                              fontSize: ScreenHeight*0.0194,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: ScreenHeight*0.005),
                        Text(
                          gameList[index]["subtitle"]!,
                          style: TextStyle(
                            color: Colors.white70, fontSize: ScreenHeight*0.0135, fontFamily: 'Poppins', fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: ScreenHeight*0.0124),
                        Container(
                          width: ScreenWidth*0.39,
                          height: ScreenHeight*0.05,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.play_arrow,
                                  color: Colors.deepPurple, size: ScreenHeight*0.022),
                              SizedBox(width: ScreenWidth*0.015),
                              Text(
                                gameList[index]["button"]!,
                                style: TextStyle(
                                    color: Colors.deepPurple,
                                    fontFamily: 'Poppins',
                                    fontSize: ScreenHeight*0.0145,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
