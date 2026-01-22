import 'dart:convert';

import 'package:classico/registerpage.dart';
import 'package:classico/interestspage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:iconly/iconly.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'datingbody.dart';
import 'homepage.dart';

class OtpVerify extends StatefulWidget {

  final String phone;
  OtpVerify({required this.phone});

  @override
  State<OtpVerify> createState() => _OtpVerifyState();
}

class _OtpVerifyState extends State<OtpVerify> {

  TextEditingController pinController = TextEditingController();

  final String validOtp = "1234";
  String otpCode = "";
  bool showError = false;
  String errorText = "";

  // final handleControllers = HandleControllers(
  //   controllers: List.generate(4, (_) => TextEditingController()),
  // );

  @override
  Widget build(BuildContext context) {

    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    const focusedBorderColor = Color.fromRGBO(23, 171, 144, 1);
    const fillColor = Color.fromRGBO(243, 246, 249, 0);
    const borderColor = Color.fromRGBO(23, 171, 144, 0.4);

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Color.fromRGBO(30, 60, 87, 1),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: borderColor),
      ),
    );


    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: ScreenWidth*0.055),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: ScreenHeight*0.064),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
                child: Icon(IconlyBold.arrow_left,)),
            SizedBox(height: ScreenHeight*0.032),
            Text(
              "OTP code verification..",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: ScreenWidth*0.058,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: ScreenHeight*0.0120),
            Text(
              "We have sent an OTP to your number. Please enter it below to verify.",
              style: TextStyle( fontFamily: 'Poppins', fontSize: ScreenWidth*0.029),
            ),
            SizedBox(height: ScreenHeight*0.038),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "+91 ${widget.phone}",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(width: 6),
                Icon(IconlyBold.edit, size: ScreenWidth*0.040, color: Colors.black87),
              ],
            ),
            SizedBox(height: ScreenHeight*0.040),
            Center(
              child: Pinput(
                controller: pinController,
                defaultPinTheme: defaultPinTheme,
                separatorBuilder: (index) => const SizedBox(width: 8),
                // validator: (value) {
                //   return value == '2222' ? null : 'Pin is incorrect';
                // },
                hapticFeedbackType: HapticFeedbackType.lightImpact,
                onCompleted: (pin) {
                  debugPrint('onCompleted: $pin');
                },
                onChanged: (value) {
                  debugPrint('onChanged: $value');
                },
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 9),
                      width: 22,
                      height: 1,
                      color: focusedBorderColor,
                    ),
                  ],
                ),
                focusedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: focusedBorderColor),
                  ),
                ),
                submittedPinTheme: defaultPinTheme.copyWith(
                  decoration: defaultPinTheme.decoration!.copyWith(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(19),
                    border: Border.all(color: focusedBorderColor),
                  ),
                ),
                errorPinTheme: defaultPinTheme.copyBorderWith(
                  border: Border.all(color: Colors.black),
                ),
              ),
            ),
            //   OtpTextField(
            //   numberOfFields: 4,
            //   fieldWidth: ScreenWidth * 0.13,
            //   borderRadius: BorderRadius.circular(14),
            //   showFieldAsBox: true,
            //   keyboardType: TextInputType.number,
            //   borderColor: Colors.black,
            //   focusedBorderColor: Colors.purple,
            //   enabledBorderColor: Colors.black,
            //   onSubmit: (value) {
            //     otpCode = value;
            //   },
            // ),
            if (showError)
              Padding(
                padding: EdgeInsets.only(top: ScreenHeight*0.0125),
                child: Center(
                  child: Text(errorText, style: TextStyle(color: Colors.red, fontSize: 12,),
                  ),
                ),
              ),
            SizedBox(height: ScreenHeight*0.033),
            Center(
              child: Column(
                children: [
                  Text(
                    "Didn't receive OTP?",
                    style: TextStyle(color: Colors.black87, fontFamily: 'Poppins', fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: ScreenHeight*0.014),
                  Text(
                    "Resend available in 44 s",
                    style: TextStyle(fontWeight: FontWeight.w500, fontFamily: 'Poppins', fontSize: 13),
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenHeight*0.035,),
            GestureDetector(
              onTap: () async {
                // if (otpCode.isEmpty) {
                //   setState(() {
                //     showError = true;
                //     errorText = "Please enter OTP";
                //   });
                //   return;
                // }
                // if (otpCode.length < 4) {
                //   setState(() {
                //     showError = true;
                //     errorText = "OTP must be 4 digits";
                //   });
                //   return;
                // }
                // if (otpCode == validOtp) {
                //   SharedPreferences prefs = await SharedPreferences.getInstance();
                //   String userId = widget.phone;
                //   await prefs.setString("userId", userId);
                //   print("LOGIN USER ID = $userId");
                //   Navigator.push(context, MaterialPageRoute(builder: (_) => CreateAccount()),
                //   );
                // }
                // else {
                //   setState(() {
                //     showError = true;
                //     errorText = "Invalid OTP — please try again";
                //   });
                // }
                verifyOtp(widget.phone, pinController.text );
              },
              child: Container(
                height: ScreenHeight*0.055,
                width: ScreenWidth*0.87,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xff7A3DF0),
                      Color(0xff2C235E),
                      Colors.black
                    ],),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: Center(
                  child: Text(
                    "Verify OTP",
                    style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: ScreenWidth*0.047),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }


  Future<void> verifyOtp(phone, otp) async {

    if (otp != "1234") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid OTP")),
      );
      return;
    }
    loginNumber(phone);
  }


  // Future<void> verifyOtp(phone, otp)async{
  //   final response = await http.get(Uri.parse("https://otp.fctechteam.org/verifyotp.php?mobile=$phone&otp=$otp"));
  //   var data = json.decode(response.body);
  //
  //   print(data);
  //   print(data["error"]);
  //   if (data["error"] == "200") {
  //     loginNumber(phone);
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please Enter Correct Otp')));
  //   }
  // }

  Future<void> loginNumber(phone) async {
    final response = await http.post(
      Uri.parse("https://noida.fctesting.shop/api/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "phone": phone,
      }),
    );
    var data = jsonDecode(response.body);
    print(response.statusCode);
    print(data);
    if (response.statusCode == 200) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", data["token"]);
      await prefs.setString("myId", data["user"]["userId"].toString());
      await prefs.setString("myName", data["user"]["name"]);
      await prefs.setString("phone", data["user"]["phone"]);

      print("LOGIN USER ID = ${data["user"]["userId"]}");
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => Interests()),
       (route) => false,
      );

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Login Successfully")));
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => CreateAccount()));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User not login — please register")));
    }
  }
}

// https://otp.fctechteam.org/send_otp.php?mobile=9161440593&digit=4&mode=live
//https://fcadmin.fctesting.shop/api/auth/login
//https://otp.fctechteam.org/send_otp.php?mobile=$phone&digit=4&mode=live
//https://fcadmin.fctesting.shop/api/auth/signup