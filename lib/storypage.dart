import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class StoryUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.only(top: ScreenHeight*0.067, left: ScreenWidth*0.080),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
                child: Icon(IconlyBold.arrow_left, color: Colors.white, size: ScreenWidth*0.065,)),
            Spacer(),
             Row(
               mainAxisAlignment: MainAxisAlignment.end,
               children: [
                 Padding(
                   padding: EdgeInsets.only(right: ScreenWidth*0.025, bottom: ScreenHeight*0.0200),
                   child: Container(
                     height: ScreenHeight*0.04,
                     width: ScreenWidth*0.10,
                     decoration: BoxDecoration(
                         color: Colors.white,
                         shape: BoxShape.circle
                     ), child: Icon(IconlyLight.heart, color: Colors.black,),
                   ),
                 ),
                 Padding(
                   padding: EdgeInsets.only(right: ScreenWidth*0.060, bottom: ScreenHeight*0.0200),
                   child: Text('0', style: TextStyle(color: Colors.white, fontSize: 18),),
                 )
               ],
             )
            
          ],
        ),
      ),
    );
  }

}