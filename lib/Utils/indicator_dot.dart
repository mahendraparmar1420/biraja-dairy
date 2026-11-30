///File name : indicator_dot.dart
///Developer: Jigar Bhakhar
///Date: 3rd May 2023
///Purpose : Image index Dot view

import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';

class IndicatorDot extends StatelessWidget {
  const IndicatorDot({
    Key? key,
    required this.isActive,
  }) : super(key: key);
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4,
      width: 8,
      decoration: BoxDecoration(
        color: isActive ? ColorConstraint.appSecondaryColor : ColorConstraint.appPrimaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
  }
}