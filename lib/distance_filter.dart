import 'package:flutter/material.dart';

/// 🔹 Distance Slider
class DistanceFilter extends StatelessWidget {
  final double distanceValue;
  final ValueChanged<double> onChanged;

  const DistanceFilter({
    Key? key,
    required this.distanceValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Distance Range",
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500)),
            Text("${distanceValue.toInt()} km"),
          ],
        ),
        Slider(
          min: 0,
          max: 1000,
          value: distanceValue,
          activeColor: Colors.deepPurple,
          onChanged: onChanged,
        ),
        Divider(height: h * 0.022),
      ],
    );
  }
}
