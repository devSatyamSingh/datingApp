import 'package:classico/appbar_widget.dart';
import 'package:classico/filter_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:iconly/iconly.dart';

class MatchesUI extends StatefulWidget {
  @override
  State<MatchesUI> createState() => _MatchesUIState();
}

class _MatchesUIState extends State<MatchesUI> {
  double distanceValue = 1000;
  RangeValues ageRange = const RangeValues(18, 60);
  int selectedValue = 0;

  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: ScreenWidth * 0.005,
              right: ScreenWidth * 0.004,
            ),
            child: AppBarJi(
              title: "Matches",
              leftIcon: Icon(
                Icons.auto_awesome,
                size: ScreenHeight * 0.025,
                color: Colors.white,
              ),
              rightIcon: Icon(
                IconlyLight.filter,
                color: Colors.white,
                size: ScreenHeight * 0.024,
              ),
              onRightTap: openFilterSheet,
            ),
          ),
          SizedBox(height: ScreenHeight * 0.0115),
          MatchesProfileCard(
            w: ScreenWidth,
            h: ScreenHeight,
          ),
          SizedBox(height: ScreenHeight * 0.003),
        ],
      ),
    );
  }
  void openFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return FilterBottomSheet(
              distanceValue: distanceValue,
              ageRange: ageRange,
              selectedValue: selectedValue,

              onDistanceChanged: (v) {
                setModalState(() {
                  distanceValue = v;
                });
              },
              onAgeChanged: (v) {
                setModalState(() {
                  ageRange = v;
                });
              },
              onGenderChanged: (v) {
                setModalState(() {
                  selectedValue = v;
                });
              },
              onApply: () {
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }
}


class MatchesProfileCard extends StatelessWidget {
  final double w;
  final double h;

  const MatchesProfileCard({
    Key? key,
    required this.w,
    required this.h,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: h * 0.745,
          width: w * 0.92,
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/user profile.jpg'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        /// NAME
        Positioned(
          top: h * 0.580,
          left: w * 0.040,
          child: Text(
            'Satyam babu',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              fontSize: 22,
              fontFamily: 'Poppins',
            ),
          ),
        ),

        /// AGE
        Positioned(
          top: h * 0.615,
          left: w * 0.040,
          child: Text(
            '24 years',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
              color: Colors.black87,
              fontSize: 15,
            ),
          ),
        ),

        /// KM
        Positioned(
          top: h * 0.642,
          left: w * 0.040,
          child: Text(
            '1234 km',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              fontSize: 15,
            ),
          ),
        ),

        /// ❌ CLOSE
        Positioned(
          top: h * 0.670,
          left: w * 0.166,
          child: Container(
            height: h * 0.049,
            width: w * 0.11,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.8),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Icon(
                Icons.close,
                size: h * 0.030,
                color: Colors.red,
              ),
            ),
          ),
        ),

        /// ❤️ LIKE
        Positioned(
          top: h * 0.670,
          left: w * 0.600,
          child: Container(
            height: h * 0.049,
            width: w * 0.11,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.8),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Icon(
                IconlyBold.heart,
                size: h * 0.030,
                color: Colors.purple,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
