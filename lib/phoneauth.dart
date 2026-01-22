import 'dart:convert';

import 'package:classico/registerpage.dart';
import 'package:classico/interestspage.dart';
import 'package:classico/otpverifypage.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:http/http.dart' as http;

class OtpPageUI extends StatefulWidget {
  const OtpPageUI({super.key});

  @override
  State<OtpPageUI> createState() => _OtpPageUIState();
}

class _OtpPageUIState extends State<OtpPageUI> {

  final _formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 60, left: 18, right: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: ScreenHeight * 0.05),
            Text(
              "Welcome back...",
              style: TextStyle(
                fontSize: ScreenWidth * 0.06,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(height: ScreenHeight * 0.01),

            Text(
              "Please enter your mobile number to sign in.",
              style: TextStyle(
                fontSize: ScreenWidth * 0.033,
                fontFamily: 'Poppins',
                color: Colors.grey.shade600,
              ),
            ),

            SizedBox(height: ScreenHeight * 0.03),

            Text(
              "Mobile Number",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: ScreenWidth * 0.04,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: ScreenHeight * 0.012),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: ScreenWidth * 0.90,
                  padding: EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400.withAlpha(40),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            Text(
                              "+91",
                              style: TextStyle(
                                fontSize: ScreenWidth * 0.04,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Icon(IconlyBold.arrow_down_2, size: 18),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: phoneController,
                          cursorColor: Colors.purple,
                          keyboardType: TextInputType.number,
                          maxLength: 10,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            hintText: "Phone Number",
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding:
                            EdgeInsets.symmetric(vertical: 14),
                            counterText: "",
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Mobile number required";
                            }
                            if (value.length != 10) {
                              return "Mobile number must be 10 digits";
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenHeight * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?", style: TextStyle(color: Colors.black),),
                TextButton(onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => CreateAccount()));
                }, child: Text('Sign up', style: TextStyle(color: Colors.black87),))
              ],
            ),
            SizedBox(height: ScreenHeight * 0.02),
            InkWell(
              onTap: () {
                // if (_formKey.currentState!.validate()) {
                //   loginNumber(phoneController.text);
                // }
                sendOtp(phoneController.text);

              },
              child: Container(
                height: ScreenHeight * 0.053,
                width: ScreenWidth * 0.90,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xff7A3DF0),
                      Color(0xff2C235E),
                      Colors.black,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: Text(
                    "Send OTP",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Poppins',
                      fontSize: ScreenWidth * 0.045,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendOtp(phone)async{
    final response = await http.get(Uri.parse("https://otp.fctechteam.org/send_otp.php?mobile=$phone&digit=4&mode=test"));
    var data = json.decode(response.body);
    print(data);
    print(response.body);
    print(data["error"]);
    if (data["error"] == "200") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => OtpVerify(phone: phone)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Otp not send - Please enter correct number')));
    }
  }

  // Future<void> loginNumber(phone) async {
  //   final url = Uri.parse("https://fcadmin.fctesting.shop/api/auth/loginWithNumber");
  //   final response = await http.post(url,
  //     headers: {
  //       "Content-Type": "application/json",
  //       "Accept": "application/json",
  //     },
  //     body: jsonEncode({
  //       "mobile": phone,
  //     }),
  //   );
  //   var data = jsonDecode(response.body);
  //   print(response.statusCode);
  //   print(data);
  //   if (response.statusCode == 200) {
  //     Navigator.push(context, MaterialPageRoute(builder: (context) => OtpVerify(phone: phone),));
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User not login — something went wrong")));
  //   }
  // }
}
