import 'package:classico/messagepage.dart';
import 'package:classico/usermodal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:iconly/iconly.dart';

class ProfileScreen extends StatefulWidget {
  final ListModel user;

  ProfileScreen({required this.user});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {


  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: ScreenHeight * 0.315,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.pink.shade100.withOpacity(0.5),
                ),
              ),
              SizedBox(height: ScreenHeight*0.0145),
              Column(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: ScreenHeight*0.118,
                        width: ScreenHeight*0.118,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.shade200,
                              blurRadius: 20,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Container(
                          height: ScreenHeight*0.100,
                          width: ScreenHeight*0.100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade300,
                          ),
                          child: Icon(
                            IconlyBold.profile,
                            size: ScreenHeight*0.085,
                            color: Colors.pink.shade200,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenHeight*0.020),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${widget.user.name} (${widget.user.age})",
                        style: TextStyle(
                          fontSize: ScreenWidth*0.038,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: ScreenWidth*0.013),
                      Icon(Icons.verified, color: Colors.blue, size: ScreenHeight*0.023),
                    ],
                  ),
                  SizedBox(height: ScreenHeight*0.0100),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(FontAwesomeIcons.mapPin, size: 16, color: Colors.red),
                    ],
                  ),
                  SizedBox(height: ScreenHeight*0.0125),
                  Container(
                    height: ScreenHeight*0.038,
                    width: ScreenWidth*0.40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      border: Border.all(color: Colors.deepPurple),
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MessagePage(user: widget.user),
                            ),
                          );
                        },
                        child: Text(
                          'Send Message',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenHeight*0.019),
              Container(
                height: ScreenHeight*0.090,
                width: ScreenWidth*0.90,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade100.withOpacity(0.9),
                      blurRadius: 2,
                      spreadRadius: 2,
                      offset: Offset(4, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: ScreenWidth*0.050, top: ScreenHeight*0.0160),
                      child: Text(
                        '! About',
                        style: TextStyle(fontWeight: FontWeight.w500, fontFamily: 'Poppins',),
                      ),
                    ),
                    SizedBox(height: ScreenHeight*0.0150),
                    Padding(
                      padding: EdgeInsets.only(left: ScreenWidth*0.035),
                      child: Text(
                        'No bio available',
                        style: TextStyle(color: Colors.grey, fontFamily: 'Poppins', fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenHeight * 0.025),
              Container(
                height: ScreenHeight*0.04,
                width: double.infinity,
                color: Colors.white,
                child:TabBar(
                  indicatorColor: Colors.purple,
                  tabs: [
                    Tab(icon: Icon(IconlyLight.category, color: Colors.purple)),
                    Tab(icon: Icon(IconlyLight.video, color: Colors.purple)),
                    Tab(icon: Icon(IconlyLight.edit_square, color: Colors.purple)),
                  ],
                ),
              ),
              SizedBox(height: ScreenHeight*0.400,
                child: TabBarView(children: [
                  Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: ScreenHeight*0.035, horizontal: ScreenWidth*0.030),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade50,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.photo_library_outlined,
                            color: Colors.deepPurple,
                            size: ScreenHeight*0.040,
                          ),
                          SizedBox(height: ScreenHeight*0.0120),
                          Text(
                            "No Images Yet",
                            style: TextStyle(fontSize: ScreenWidth*0.033, fontWeight: FontWeight.w600, fontFamily: 'Poppins',),
                          ),
                          SizedBox(height: ScreenHeight*0.006),
                          Text(
                            "Upload your best picture to let others know you better",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: ScreenWidth*0.028, fontFamily: 'Poppins',),
                          ),
                        ],
                      ),
                    ),
                  ), // image wala hai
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
}
