import 'dart:convert';

import 'package:classico/homepage.dart';
import 'package:classico/phoneauth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:iconly/iconly.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'interestspage.dart';

class CreateAccount extends StatefulWidget {
  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {

  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final dobController = TextEditingController();
  final referralController = TextEditingController();

  int selectedValue = 0; // gender ke liye index

  Widget datingField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboard = TextInputType.text,
    bool obscure = false,
    int? maxLength,
    Widget? suffix,
    bool requiredField = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(
            fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
        SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade400.withAlpha(40),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Icon(icon, color: Colors.deepPurple),
              ),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: keyboard,
                  obscureText: obscure,
                  maxLength: maxLength,
                  decoration: InputDecoration(
                    hintText: hint,
                    border: InputBorder.none,
                    counterText: "",
                    suffixIcon: suffix,
                  ),
                  validator: (value) {
                    if (requiredField && (value == null || value.isEmpty)) {
                      return "$label is required";
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 22),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    final ScreenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: ScreenHeight*0.075, left: ScreenWidth*0.048, right: ScreenWidth*0.048),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(IconlyBold.arrow_left),
              ),
              SizedBox(height: ScreenHeight*0.025),
              Text("Create an account 👨‍💻",
                  style: TextStyle(
                      fontSize: ScreenWidth*0.056,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600)),
              SizedBox(height: ScreenHeight*0.0130),
              Text(
                "Create your account in seconds. We will help you find your perfect match.",
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: ScreenWidth*0.030,
                    color: Colors.grey.shade600),
              ),
              SizedBox(height: ScreenHeight*0.032),
              datingField(
                label: "Name",
                hint: "Enter your name",
                icon: IconlyBold.user_2,
                controller: nameController,
              ),
              datingField(
                label: "User Name",
                hint: "Enter your user name",
                icon: IconlyBold.user_2,
                controller: userNameController,
              ),
              datingField(
                label: "Email",
                hint: "Enter your email",
                icon: IconlyBold.message,
                controller: emailController,
                keyboard: TextInputType.emailAddress,
                suffix: Icon(IconlyBold.edit),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400.withAlpha(40),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: TextFormField(
                        controller: otpController,
                        decoration: InputDecoration(
                          hintText: "Enter OTP",
                          border: InputBorder.none,
                          contentPadding:
                          EdgeInsets.symmetric(horizontal: ScreenWidth*0.028, vertical: ScreenHeight*0.0135),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "OTP required";
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenWidth*0.030),
                  Container(
                    height: ScreenHeight*0.050,
                    width: ScreenWidth*0.25,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xff7A3DF0),
                          Color(0xff2C235E),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text("Send OTP",
                          style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins')),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenHeight*0.023),
              datingField(
                label: "Password",
                hint: "Create a strong password",
                icon: IconlyBold.lock,
                controller: passwordController,
                obscure: true,
              ),
              datingField(
                label: "Phone",
                hint: "Enter your phone",
                icon: IconlyBold.call,
                controller: phoneController,
                keyboard: TextInputType.number,
                maxLength: 10,
              ),
              Text("Gender",
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600)),
              Row(
                children: [
                  Radio(
                    value: 0,
                    activeColor: Colors.deepPurple,
                    groupValue: selectedValue,
                    onChanged: (value) {
                      setState(() {
                        selectedValue = value!;
                      });
                    },
                  ),
                  Text("Male"),
                  SizedBox(width: ScreenWidth*0.023),
                  Radio(
                    value: 1,
                    activeColor: Colors.deepPurple,
                    groupValue: selectedValue,
                    onChanged: (value) {
                      setState(() {
                        selectedValue = value!;
                      });
                    },
                  ),
                  Text("Female"),
                ],
              ),
              SizedBox(height: ScreenHeight*0.025),
              Text("Birth Date", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),),
              SizedBox(height: 6),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade400.withAlpha(40),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(IconlyBold.calendar, color: Colors.deepPurple),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: dobController,
                        readOnly: true,
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1970),
                            lastDate: DateTime.now(),
                          );

                          if (pickedDate != null) {
                            setState(() {
                              dobController.text =
                              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2,'0')}-${pickedDate.day.toString().padLeft(2,'0')}";
                            });
                          }
                        },
                        decoration: InputDecoration(
                          hintText: "mm/dd/yyyy",
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Birth Date is required";
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 22),

              datingField(
                label: "Referral Code",
                hint: "Enter your referral code (optional)",
                icon: IconlyBold.bookmark,
                controller: referralController,
                requiredField: false,
              ),
              Row(
                children: [
                  FaIcon(FontAwesomeIcons.checkSquare,
                      color: Colors.deepPurple),
                  SizedBox(width: ScreenWidth*0.025),
                  Text("I agree to Dating app Privacy Policy",
                      style: TextStyle(fontFamily: 'Poppins')),
                ],
              ),
              SizedBox(height: ScreenHeight*0.018),
              Center(
                child: Row(
                  children: [
                    Text("Already have an account?",
                        style: TextStyle(fontFamily: 'Poppins')),
                    TextButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => OtpPageUI()));
                    }, child: Text('Sign in', style: TextStyle(color: Colors.black),))
                  ],
                )
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: () {
            if (_formKey.currentState!.validate()) {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => Interests()),
              registerUser();
            }
          },
          child: Container(
            height: ScreenHeight * 0.055,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff7A3DF0),
                  Color(0xff2C235E),
                  Colors.black,
                ],
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text("Continue",
                  style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Poppins',
                      fontSize: ScreenWidth * 0.048,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> registerUser() async {
    final response = await http.post(
      Uri.parse("https://noida.fctesting.shop/api/auth/signup"),

      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": nameController.text,
        "email": emailController.text,
        "password": passwordController.text,
        "phone": phoneController.text,
        "username" : userNameController.text,
        "age": dobController.text,
      }),
    );

    final data = jsonDecode(response.body);
    print(data);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => OtpPageUI()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please Create Your Account')));
    }
  }

}
