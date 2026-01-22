import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class NotificationUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: ScreenHeight*0.055, left: ScreenWidth*0.025),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: ScreenHeight*0.006, right: ScreenWidth*0.036),
                  child: Container(
                    height: ScreenHeight * 0.063,
                    width: ScreenWidth * 1.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.deepPurple,
                    ),
                    child: Center(
                      child: Text(
                        'Notification',
                        style: TextStyle(
                          fontSize: ScreenHeight * 0.021,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: ScreenHeight * 0.020,
                  left: ScreenWidth * 0.040,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      IconlyBold.arrow_left,
                      size: ScreenHeight * 0.027,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "No notifications available",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontFamily: 'Poppins'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
