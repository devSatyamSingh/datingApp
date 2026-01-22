import 'dart:async';
import 'package:classico/homepage.dart';
import 'package:classico/interestspage.dart';
import 'package:classico/phoneauth.dart';
import 'package:classico/registerpage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkLogin();
  }
  Future<void> checkLogin() async {
    await Future.delayed(const Duration(seconds: 4));
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    if (token != null && token.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Interests()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => CreateAccount()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xff0F172A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: ScreenHeight*0.190,
              width: ScreenWidth*0.40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(image: AssetImage('assets/images/logo.png'), fit: BoxFit.cover)
              ),
            ),
             SizedBox(height: ScreenHeight*0.0100),
             Text(
              "Dating Application",
              style: TextStyle(
                fontSize: ScreenWidth*0.052,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
             SizedBox(height: ScreenHeight*0.007),
             Text(
              "Making hearts float ✨",
              style: TextStyle(
                fontSize: ScreenWidth*0.030,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
