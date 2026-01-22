import 'dart:convert';
import 'package:classico/appbar_widget.dart';
import 'package:classico/filter_bottomsheet.dart';
import 'package:classico/notification.dart';
import 'package:classico/profilescreen.dart';
import 'package:classico/usermodal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:iconly/iconly.dart';

class DatingBody extends StatefulWidget {
  @override
  State<DatingBody> createState() => _DatingBodyState();
}

class _DatingBodyState extends State<DatingBody> {
  double distanceValue = 1000;
  RangeValues ageRange = RangeValues(18, 60);
  int selectedValue = 0;

  bool isSearchOpen = false;

  // List<Map<String, dynamic>> userData = [
  //   {"name": "Shagun", "age": "23", "distance": "1234.43 km away"},
  //   {"name": "Satyam", "age": "24", "distance": "14538.43 km away"},
  //   {"name": "Michal", "age": "30", "distance": "3456.43 km away"},
  //   {"name": "shristi", "age": "22", "distance": "510.00 km away"},
  //   {"name": "Joy", "age": "18", "distance": "2341.43 km away"},
  //   {"name": "Abhi", "age": "22", "distance": "134.43 km away"},
  //   {"name": "Aman", "age": "18", "distance": "2341.43 km away"},
  //   {"name": "Shiv", "age": "22", "distance": "134.43 km away"},
  // ];
  // List<Map<String, dynamic>> userData = [];
  // List<Map<String, dynamic>> newUserData = [];


  List<ListModel> userData = [];
  List<ListModel> newUserData = [];
  bool isLoading = true;


  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  void userDataList (String query) {
    setState(() {
      newUserData = userData.where((user) => user.name.toString().toLowerCase().contains(query.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: ScreenWidth * 0.005,
              right: ScreenWidth * 0.004,
            ),
            child: isSearchOpen
                ? Padding(
              padding: EdgeInsets.only(
                top: ScreenHeight * 0.060,
                left: ScreenWidth * 0.028,
                right: ScreenWidth * 0.029,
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
                    Icon(IconlyLight.search, color: Colors.white, size: 19),
                    SizedBox(width: ScreenWidth * 0.025),
                    Expanded(
                      child: TextField(
                        onChanged: userDataList,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Search by name...",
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
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          IconlyLight.close_square,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
              : AppBarJi(
              title: "Dating App",
              leftIcon: Icon(
                IconlyLight.search,
                color: Colors.white,
                size: ScreenHeight * 0.021,
              ),
              onLeftTap: () {
                setState(() {
                  isSearchOpen = true;
                });
              },
              extraRightIcon: Icon(
                IconlyLight.notification,
                color: Colors.white,
                size: ScreenHeight * 0.024,
              ),
              onExtraRightTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NotificationUI()),
                );
              },
              rightIcon: Icon(
                IconlyLight.filter,
                color: Colors.white,
                size: ScreenHeight * 0.024,
              ),
              onRightTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: RoundedRectangleBorder(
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
              },
            )
          ),
      SizedBox(height: ScreenHeight * 0.0140),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.only(
                left: ScreenWidth * 0.043,
                right: ScreenWidth * 0.050,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: ScreenWidth * 0.040,
                mainAxisSpacing: ScreenHeight * 0.02,
                childAspectRatio: 0.71,
              ),
              itemCount: newUserData.length,
              itemBuilder: (context, index) {
                return UserGridItem(
                  user: newUserData[index],
                  w: ScreenWidth,
                  h: ScreenHeight,
                );
              },
            ),
          ),

        ],
      ),
    );
  }

  // Future<void> fetchUsers() async {
  //   final response = await http.get(Uri.parse("https://fcadmin.fctesting.shop/chatUI/list"),);
  //   var data = jsonDecode(response.body);
  //   print(response.body);
  //   if (response.statusCode == 200) {
  //     setState(() {
  //       userData = List<Map<String, dynamic>>.from(data["users"]);
  //       newUserData = userData;
  //       isLoading = false;
  //     });
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("API Failed")));
  //   }
  // }4

  Future<void> fetchUsers() async {
    final response = await http.get(Uri.parse("https://noida.fctesting.shop/chatUI/list"),);
    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      userData = [];
      for (var item in data["users"]) {
        ListModel model = ListModel.fromJson(item);
        userData.add(model);
      }
      setState(() {
        newUserData = userData;
        isLoading = false;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("API Failed")));
    }
  }

}

class UserGridItem extends StatelessWidget {
  final ListModel user;
  final double w;
  final double h;

  const UserGridItem({
    Key? key,
    required this.user,
    required this.w,
    required this.h,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String? imageUrl = user.img;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen(user: user)),
        );
      },
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade400.withOpacity(0.6),
              borderRadius: BorderRadius.circular(22),
            ),
          ),

          /// IMAGE
          Positioned.fill(
            child: (imageUrl != null && imageUrl.isNotEmpty)
                ? Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
            )
                : Center(
              child: Icon(
                IconlyBold.profile,
                size: w * 0.45,
                color: Colors.purpleAccent.shade100,
              ),
            ),
          ),

          /// ONLINE TAG
          Positioned(
            top: h * 0.012,
            left: w * 0.045,
            child: Container(
              height: h * 0.023,
              width: w * 0.14,
              decoration: BoxDecoration(
                color: Colors.grey.shade600,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(blurRadius: 2)],
              ),
              child: Center(
                child: Text(
                  'Online',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontSize: h * 0.0105,
                  ),
                ),
              ),
            ),
          ),

          /// GREEN DOT
          Positioned(
            top: h * 0.021,
            left: w * 0.055,
            child: Container(
              height: h * 0.005,
              width: w * 0.014,
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 2,
                    spreadRadius: 2,
                    color: Colors.green,
                  ),
                ],
              ),
            ),
          ),

          /// NAME
          Positioned(
            top: h * 0.14,
            left: w * 0.04,
            child: Text(
              user.name,
              style: TextStyle(
                fontSize: h * 0.020,
                fontFamily: 'Poppins',
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          /// LOCATION ICON
          Positioned(
            top: h * 0.180,
            left: w * 0.05,
            child: Container(
              height: h * 0.021,
              width: w * 0.048,
              decoration: BoxDecoration(
                color: Colors.grey.shade100.withOpacity(0.3),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                IconlyBold.location,
                size: h * 0.011,
                color: Colors.white,
              ),
            ),
          ),

          /// DISTANCE
          Positioned(
            top: h * 0.181,
            left: w * 0.12,
            child: Text(
              "${user.distance} km away",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
                fontSize: h * 0.0120,
                color: Colors.white,
              ),
            ),
          ),

          /// AGE BOX
          Positioned(
            top: h * 0.14,
            left: w * 0.33,
            child: Container(
              height: h * 0.031,
              width: w * 0.070,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                color: Colors.grey.shade200.withOpacity(0.4),
              ),
              child: Center(
                child: Text(
                  user.age.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontSize: h * 0.0140,
                  ),
                ),
              ),
            ),
          ),

          /// CLOSE BUTTON
          Positioned(
            top: h * 0.213,
            left: w * 0.07,
            child: Container(
              height: h * 0.045,
              width: w * 0.095,
              decoration: BoxDecoration(
                color: Colors.grey.shade100.withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: Icon(
                  Icons.close,
                  size: h * 0.0250,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          /// LIKE BUTTON
          Positioned(
            top: h * 0.213,
            left: w * 0.28,
            child: Container(
              height: h * 0.045,
              width: w * 0.095,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white),
              ),
              child: Center(
                child: Icon(
                  FontAwesomeIcons.heart,
                  size: h * 0.0180,
                  color: Colors.deepPurple,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
