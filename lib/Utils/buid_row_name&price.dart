///File name : build_row_name&price.dart
///Developer: Jigar Bhakhar
///Date: 4th May 2023
///Purpose : create bill inside row (name & price)

import 'package:flutter/material.dart';
import '../Constraint/font_style_fix.dart';
import '../Constraint/string_constraint.dart';

class RowBuild extends StatelessWidget {
  const RowBuild({
    Key? key,
    required this.name,
    required this.price,
    this.minus = false,
  }) : super(key: key);

  final String name;
  final String price;
  final bool? minus;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(
        left: size.width*0.04,
        right: size.width*0.04,
        top: size.height * 0.005,
        bottom: size.height * 0.005,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$name :',
            style: GlobalFontStyle.productDescFontStyle(context),
          ),
          Text(
            '${minus == true ? "- " : ""}${StringConstraint.rs} $price/-',
            style: GlobalFontStyle.productPriceFontStyle(context),
          ),
        ],
      ),
    );
  }
}