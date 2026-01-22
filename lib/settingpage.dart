import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classico/phoneauth.dart';

class SettingUI extends StatelessWidget {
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
              top: ScreenHeight * 0.058,
              left: ScreenWidth * 0.025,
            ),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: ScreenWidth * 0.013,
                    right: ScreenWidth * 0.048,
                  ),
                  child: Container(
                    height: ScreenHeight * 0.063,
                    width: ScreenWidth * 1.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.deepPurple,
                    ),
                    child: Center(
                      child: Text(
                        'Setting',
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
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      IconlyBold.arrow_left,
                      size: ScreenHeight * 0.025,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: ScreenHeight * 0.025),
          sectionTitle("Account Settings", ScreenWidth, ScreenHeight),
          SettingListTile(title: "Edit Profile"),
          SettingListTile(title: "Reset Password"),
          SettingListTile(title: "BuyPlans"),
          SettingListTile(title: "Earning"),
          SettingListTile(title: "Wallet"),

          divider(ScreenWidth),
          SizedBox(height: ScreenHeight * 0.0125),
          sectionTitle("Social & Content Settings", ScreenWidth, ScreenHeight),
          SettingListTile(title: "Invite Friend"),

          divider(ScreenWidth),
          SizedBox(height: ScreenHeight * 0.0125),
          sectionTitle("Privacy & Safety", ScreenWidth, ScreenHeight),
          SettingListTile(title: "Privacy Policy"),
          SettingListTile(title: "Help & Support"),
          SettingListTile(title: "Terms & Condition"),

          divider(ScreenWidth),
          SizedBox(height: ScreenHeight * 0.0125),
          sectionTitle("Session Control", ScreenWidth, ScreenHeight),
          SettingListTile(
            title: "Sign Out",
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                builder: (context) {
                  return Container(
                    padding: EdgeInsets.all(35),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Logout",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Are you sure you want to logout?",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 25),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(vertical: 15),
                                  side: BorderSide(color: Colors.deepPurple),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(
                                    color: Colors.deepPurple,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  final prefs = await SharedPreferences.getInstance();
                                  await prefs.remove("token");
                                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => OtpPageUI()),
                                   (route) => false,
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 15),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xff7A3DF0),
                                        Color(0xff2C235E),
                                        Colors.black,
                                      ],
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Sign Out",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                      ],
                    ),
                  );
                },
              );
            },
          ),

        ],
      ),
    );
  }
}

Widget sectionTitle(String title, double w, double h) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: w * 0.048),
    child: Row(
      children: [
        Container(
          height: h * 0.0190,
          width: w * 0.0070,
          color: Colors.deepPurple,
        ),
        SizedBox(width: w * 0.017),
        Text(
          title,
          style: TextStyle(
            fontSize: w * 0.035,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    ),
  );
}

Widget divider(double w) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: w * 0.040),
    child: Divider(color: Colors.grey.shade500, thickness: 1),
  );
}
class SettingListTile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const SettingListTile({
    Key? key,
    required this.title,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return ListTile(
      dense: true,
      visualDensity: VisualDensity(
        vertical: -2,
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: w * 0.040,
        vertical: h * 0.004,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.black54,
          fontSize: w * 0.032,
          fontFamily: 'Poppins',
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.black),
      onTap: onTap,
    );
  }
}
