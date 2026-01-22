import 'package:flutter/material.dart';

class AppBarJi extends StatelessWidget {
  final String title;
  final Widget? leftIcon;
  final VoidCallback? onLeftTap;
  final Widget? rightIcon;
  final VoidCallback? onRightTap;
  final Widget? extraRightIcon;
  final VoidCallback? onExtraRightTap;

  const AppBarJi({
    Key? key,
    required this.title,
    this.leftIcon,
    this.onLeftTap,
    this.rightIcon,
    this.onRightTap,
    this.extraRightIcon,
    this.onExtraRightTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.only(
        top: h * 0.060,
        left: w * 0.027,
        right: w * 0.027,
      ),
      child: Container(
        height: h * 0.063,
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: h * 0.020,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),

            if (leftIcon != null)
              Positioned(
                left: w * 0.027,
                top: h * 0.020,
                child: GestureDetector(
                  onTap: onLeftTap,
                  child: leftIcon!,
                ),
              ),

            if (extraRightIcon != null)
              Positioned(
                right: w * 0.13,
                top: h * 0.020,
                child: GestureDetector(
                  onTap: onExtraRightTap,
                  child: extraRightIcon!,
                ),
              ),

            if (rightIcon != null)
              Positioned(
                right: w * 0.030,
                top: h * 0.020,
                child: GestureDetector(
                  onTap: onRightTap,
                  child: rightIcon!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
