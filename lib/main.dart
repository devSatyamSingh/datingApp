import 'dart:async';
import 'package:classico/chatui.dart';
import 'package:classico/firebase_options.dart';
import 'package:classico/homepage.dart';
import 'package:classico/gameui.dart';
import 'package:classico/interestspage.dart';
import 'package:classico/matchesui.dart';
import 'package:classico/messagepage.dart';
import 'package:classico/notification.dart';
import 'package:classico/phoneauth.dart';
import 'package:classico/profilescreen.dart';
import 'package:classico/social.dart';
import 'package:classico/splashscreen.dart';
import 'package:classico/userprofile.dart';
import 'package:classico/videopage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false, primarySwatch: Colors.blue), //
      home: SplashScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
          title: Text('UI'),
        ),
        body: Container(),
    );
  }
}
