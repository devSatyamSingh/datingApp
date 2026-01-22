import 'package:classico/distance_filter.dart';
import 'package:flutter/material.dart';

import 'age_filter.dart';
import 'gender_filter.dart';

class FilterBottomSheet extends StatelessWidget {
  final double distanceValue;
  final RangeValues ageRange;
  final int selectedValue;
  final ValueChanged<double> onDistanceChanged;
  final ValueChanged<RangeValues> onAgeChanged;
  final ValueChanged<int> onGenderChanged;
  final VoidCallback onApply;

  const FilterBottomSheet({
    Key? key,
    required this.distanceValue,
    required this.ageRange,
    required this.selectedValue,
    required this.onDistanceChanged,
    required this.onAgeChanged,
    required this.onGenderChanged,
    required this.onApply,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        height: h * 0.70,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: h * 0.005,
                width: w * 0.083,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: h * 0.012),
            Center(
              child: Text(
                "Filter & Show",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: w * 0.035,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Divider(height: h * 0.022),

            DistanceFilter(
              distanceValue: distanceValue,
              onChanged: onDistanceChanged,
            ),

            AgeRangeFilter(
              ageRange: ageRange,
              onChanged: onAgeChanged,
            ),

            GenderFilter(
              selectedValue: selectedValue,
              onChanged: onGenderChanged,
            ),

            SizedBox(height: h * 0.06),

            GestureDetector(
              onTap: onApply,
              child: Container(
                width: double.infinity,
                height: h * 0.060,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    "Apply Filters",
                    style: TextStyle(
                      fontSize: w * 0.037,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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
}
