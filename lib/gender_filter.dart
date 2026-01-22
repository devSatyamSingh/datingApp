import 'package:flutter/material.dart';

class GenderFilter extends StatelessWidget {
  final int selectedValue;
  final ValueChanged<int> onChanged;

  const GenderFilter({
    Key? key,
    required this.selectedValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    Widget radio(int value, String text) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio(
            value: value,
            groupValue: selectedValue,
            activeColor: Colors.deepPurple,
            onChanged: (v) => onChanged(v!),
          ),
          Text(text),
          SizedBox(width: w * 0.025),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Show Me", style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: h * 0.012),
        Wrap(
          children: [
            radio(0, "All"),
            radio(1, "Male"),
            radio(2, "Female"),
            radio(3, "Other"),
          ],
        ),
      ],
    );
  }
}
