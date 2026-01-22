
import 'package:flutter/material.dart';
class AgeRangeFilter extends StatelessWidget {
  final RangeValues ageRange;
  final ValueChanged<RangeValues> onChanged;

  const AgeRangeFilter({
    Key? key,
    required this.ageRange,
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
            Text("Age Range",
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500)),
            Text("${ageRange.start.toInt()} - ${ageRange.end.toInt()}"),
          ],
        ),
        RangeSlider(
          min: 18,
          max: 60,
          values: ageRange,
          activeColor: Colors.deepPurple,
          onChanged: onChanged,
        ),
        Divider(height: h * 0.022),
      ],
    );
  }
}
