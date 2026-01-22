import 'package:classico/homepage.dart';
import 'package:classico/social.dart';
import 'package:classico/videopage.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'gameui.dart';

class Interests extends StatefulWidget {
  @override
  State<Interests> createState() => _InterestsState();
}

class _InterestsState extends State<Interests> {

  String selectedInterest = "";

  @override
  Widget build(BuildContext context) {

    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [

          SizedBox(height: h * 0.075),

          /// TITLE
          Center(
            child: ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  colors: [Colors.deepPurple, Colors.pink],
                ).createShader(bounds);
              },
              child: Text(
                "What interests you?",
                style: TextStyle(
                  fontSize: w * 0.065,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins',
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: h * 0.012),
          Text(
            "Choose your favorite activites to get Started",
            style: TextStyle(color: Colors.grey, fontFamily: 'Poppins'),
          ),
          SizedBox(height: h * 0.022),
          InterestCard(
            w: w,
            h: h,
            image: "assets/images/pic1.jpg",
            color: Colors.pink.withOpacity(0.8),
            icon: IconlyBold.heart,
            title: "Dating",
            subtitle: "Find your perfect match",
            isSelected: selectedInterest == "dating",
            onTap: () {
              setState(() {
                selectedInterest =
                selectedInterest == "dating" ? "" : "dating";
              });
            },
          ),
          SizedBox(height: h * 0.0155),
          InterestCard(
            w: w,
            h: h,
            image: "assets/images/pic2.jpg",
            color: Colors.purple.withOpacity(0.7),
            icon: IconlyBold.video,
            title: "Video Content",
            subtitle: "Create & watch videos",
            isSelected: selectedInterest == "video",
            onTap: () {
              setState(() {
                selectedInterest =
                selectedInterest == "video" ? "" : "video";
              });
            },
          ),
          SizedBox(height: h * 0.0155),
          InterestCard(
            w: w,
            h: h,
            image: "assets/images/pic1.jpg",
            color: Colors.cyan.withOpacity(0.8),
            icon: IconlyBold.user_2,
            title: "Social Hub",
            subtitle: "Connect with friends",
            isSelected: selectedInterest == "social",
            onTap: () {
              setState(() {
                selectedInterest =
                selectedInterest == "social" ? "" : "social";
              });
            },
          ),

          SizedBox(height: h * 0.0155),

          InterestCard(
            w: w,
            h: h,
            image: "assets/images/pic3.jpg",
            color: Colors.orange.withOpacity(0.8),
            icon: IconlyBold.game,
            title: "Game Zone",
            subtitle: "Play your favourite game",
            isSelected: selectedInterest == "game",
            onTap: () {
              setState(() {
                selectedInterest =
                selectedInterest == "game" ? "" : "game";
              });
            },
          ),
          SizedBox(height: h * 0.18),
          GestureDetector(
            onTap: () {
              if (selectedInterest.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please select at least one option"),
                  ),
                );
                return;
              }
              if (selectedInterest == "dating") {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => DatingUI()),
                (route) => false,
                );
              }
              if (selectedInterest == "video") {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => VideoPage()));
              }
              if (selectedInterest == "social") {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => SocialUI()));
              }
              if (selectedInterest == "game") {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => GamesUI()));
              }
            },

            child: Container(
              height: h * 0.055,
              width: w * 0.87,
              decoration: selectedInterest.isEmpty
                  ? BoxDecoration(
                color: Colors.grey.shade600,
                borderRadius: BorderRadius.circular(5),
              )
                  :  BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xff7A3DF0),
                    Color(0xff2C235E),
                    Colors.black
                  ],
                ),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Center(
                child: Text(
                  "Continue",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontSize: w * 0.047,
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}


class InterestCard extends StatelessWidget {

  final double w;
  final double h;
  final String image;
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const InterestCard({
    Key? key,
    required this.w,
    required this.h,
    required this.image,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            height: h * 0.13,
            width: w * 0.86,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            height: h * 0.13,
            width: w * 0.86,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              color: color,
            ),
            padding: EdgeInsets.only(left: w * 0.050),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: h * 0.034),
                SizedBox(width: w * 0.035),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Poppins',
                        fontSize: w * 0.043,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isSelected)
            const Positioned(
              right: 15,
              top: 10,
              child: Icon(
                Icons.check_circle,
                color: Colors.deepPurple,
                size: 24,
              ),
            ),
        ],
      ),
    );
  }
}

