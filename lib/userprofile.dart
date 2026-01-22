import 'dart:convert';

import 'package:classico/settingpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:iconly/iconly.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile extends StatefulWidget {
  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {

  String name = "";
  String username = "";
  String age = "";
  bool isLoading = true;

  int calculateAge(String dob) {
    DateTime birthDate = DateTime.parse(dob);
    DateTime today = DateTime.now();

    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }


  @override
  Widget build(BuildContext context) {


    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: SingleChildScrollView(
          child: isLoading
              ? Center(child: CircularProgressIndicator())
              :Column(
            children: [
              Container(
                height: ScreenHeight*0.315,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.pink.shade100.withOpacity(0.5)
                ), child: Padding(
                  padding: EdgeInsets.only(bottom: ScreenHeight*0.180, left: ScreenWidth*0.85),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SettingUI()));
                    },
                      child: Icon(IconlyLight.more_circle, size: ScreenHeight*0.030, color: Colors.grey.shade700,)),
                ),
              ),
              Transform.translate(
                offset: Offset(0, -40),
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: ScreenWidth*0.10,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: ScreenWidth*0.095,
                            backgroundColor: Colors.purple.shade100.withOpacity(0.5),
                            child: Icon(IconlyBold.profile, size: ScreenHeight*0.060, color: Colors.pink.shade200),
                          ),
                        ),
                        Positioned(
                          top: ScreenHeight*0.0120,
                          left: ScreenWidth*0.160,
                          child: CircleAvatar(
                            radius: ScreenWidth*0.028,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: ScreenWidth*0.029,
                              backgroundColor: Colors.white,
                              child: Icon(Icons.add, size: ScreenHeight*0.023, color: Colors.black),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: ScreenHeight*0.006),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("$name ($age)",
                            style: TextStyle(
                                fontSize: ScreenWidth*0.032, fontWeight: FontWeight.w600, fontFamily: 'Poppins')),
                        SizedBox(width: ScreenWidth*0.013),
                        Icon(Icons.verified, color: Colors.blue, size: ScreenHeight*0.023),
                      ],
                    ),
                    SizedBox(height: ScreenHeight*0.003),
                    Text( username, style: TextStyle(fontSize: 12, fontFamily: 'Poppins', color: Colors.black54)),
                    SizedBox(height: ScreenHeight*0.003),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(FontAwesomeIcons.mapPin, size: 15, color: Colors.red),
                        SizedBox(width: 4,),
                        Text("City", style: TextStyle(fontSize: 13, fontFamily: 'Poppins', color: Colors.black54)),
                      ],
                    ),
                    SizedBox(height: ScreenHeight*0.004),
                    Text("Update your Bio",
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: ScreenWidth*0.040),
                padding: EdgeInsets.symmetric(vertical: ScreenHeight*0.0180),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text("8",
                            style: TextStyle(
                                fontSize: ScreenWidth*0.035, fontWeight: FontWeight.w500, color: Colors.purple, fontFamily: 'Poppins')),
                        Text("Matches", style: TextStyle(fontWeight: FontWeight.w500, fontSize: ScreenWidth*0.026, fontFamily: 'Poppins'),),
                      ],
                    ),
                    Column(
                      children: [
                        Text("34",
                            style: TextStyle(
                                fontSize: ScreenWidth*0.034, fontWeight: FontWeight.w500, color: Colors.purple, fontFamily: 'Poppins')),
                        Text("Video", style: TextStyle(fontWeight: FontWeight.w500, fontSize: ScreenWidth*0.027, fontFamily: 'Poppins'),),
                      ],
                    ),
                    Column(
                      children: [
                        Text("0",
                            style: TextStyle(
                                fontSize: ScreenWidth*0.034, fontWeight: FontWeight.w500, color: Colors.purple, fontFamily: 'Poppins')),
                        Text("Game Won", style: TextStyle(fontWeight: FontWeight.w500, fontSize: ScreenWidth*0.027, fontFamily: 'Poppins'),),
                      ],
                    ),
                    Column(
                      children: [
                        Text("0",
                            style: TextStyle(
                                fontSize: ScreenWidth*0.034, fontWeight: FontWeight.w500, color: Colors.purple, fontFamily: 'Poppins')),
                        Text(" Total Earning", style: TextStyle(fontWeight: FontWeight.w500, fontSize: ScreenWidth*0.027, fontFamily: 'Poppins'),),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenHeight*0.023),
              TabBar(
                indicatorColor: Colors.purple,
                tabs: [
                  Tab(icon: Icon(IconlyLight.category, color: Colors.purple)),
                  Tab(icon: Icon(IconlyLight.video, color: Colors.purple)),
                  Tab(icon: Icon(IconlyLight.edit_square, color: Colors.purple)),
                ],
              ),
              SizedBox(height: ScreenHeight*0.400,
                child: TabBarView(children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: ScreenWidth*0.028),
                        child: Container(
                          height: ScreenHeight*0.330,
                          width: ScreenWidth*0.45,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                  image: AssetImage("assets/images/pic2.jpg"),
                                  fit: BoxFit.cover
                              )
                          ),
                        ),
                      ),
                      SizedBox(width: ScreenWidth*0.027),
                      Padding(
                        padding: EdgeInsets.only(right: ScreenWidth*0.038),
                        child: Container(
                          height: ScreenHeight*0.330,
                          width: ScreenWidth*0.45,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                  image: AssetImage("assets/images/pic3.jpg"),
                                  fit: BoxFit.cover
                              )
                          ),
                        ),
                      ),
                    ],
                  ), // grid wala hai
                  Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: ScreenHeight*0.035, horizontal: ScreenWidth*0.090),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade50,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(IconlyBold.video, size: 40, color: Colors.deepPurple,),
                          SizedBox(height: ScreenHeight*0.0120),
                          Text(
                            "No Videos Yet",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: ScreenWidth*0.033,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: ScreenHeight*0.006),
                          Text(
                            "Share short clips to showcase your vibe!",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: ScreenWidth*0.030, fontFamily: 'Poppins',),
                          ),
                        ],
                      ),
                    ),
                  ), // video wala hai ye
                  SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Gender", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins')),
                        SizedBox(height: ScreenHeight*0.006),
                        Text("Male", style: TextStyle(color: Colors.grey)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Height / Weight", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins')),
                        SizedBox(height: ScreenHeight*0.006),
                        Text("null / null", style: TextStyle(color: Colors.grey)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Occupation", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins')),
                        SizedBox(height: ScreenHeight*0.006),
                        Text("null", style: TextStyle(color: Colors.grey)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Interests", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.005,),
                        Text("Select lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.030)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Language I know", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.005,),
                        Text("Select lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.030)),
                        Divider(height: ScreenHeight*0.027,),
                        Text("Religion", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        Divider(height: ScreenHeight*0.038,),
                        Text("Relationship Goal", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Basic", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.0120),
                        Wrap(
                          spacing: 11,
                          runSpacing: 11,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Zodiac'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Education'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Family Plans'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Communication style'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Love Style'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Blood Type'),
                            ),
                          ],
                        ),
                        Divider(height: 30),
                        Text("Lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Pets'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Drinking Habits'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Smoking Habits'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Workout'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Diatary Preferences'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Social Media Presence'),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.030, vertical: ScreenHeight*0.0127),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey.shade300)
                              ), child: Text('Sleeping Habits'),
                            ),
                          ],
                        ),
                        Divider(height: ScreenHeight*0.033),
                        Text("Interests", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.005,),
                        Text("Select lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.030)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Movies Preferences", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.005,),
                        Text("Select lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.030)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Book Preferences", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.005,),
                        Text("Select lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.030)),
                        Divider(height: ScreenHeight*0.033),
                        Text("Travel Preferences", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.034)),
                        SizedBox(height: ScreenHeight*0.005,),
                        Text("Select lifestyle", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', fontSize: ScreenWidth*0.030)),
                      ],
                    ),
                  ), // ye edit wala hai
                ]
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> fetchProfile() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      if (token == null || token.isEmpty) {
        setState(() {
          isLoading = false;
        });
        return;
      }
      final response = await http.get(
        Uri.parse("https://noida.fctesting.shop/api/auth/profile"),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data["success"] == true) {
        String dobString = data["user"]["age"];
        setState(() {
          name = data["user"]["name"] ?? "";
          username = data["user"]["username"] ?? "";
          age = calculateAge(dobString).toString();
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("PROFILE ERROR => $e");
      setState(() {
        isLoading = false;
      });
    }
  }


}