///File name : globalTextFiledOtp.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : Global Otp view
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';

import '../Constraint/color_constraint.dart';

class GlobalTextFiledOTP extends StatelessWidget {
  const GlobalTextFiledOTP({Key? key, required this.first, required this.last})
      : super(key: key);
  final bool? last;
  final bool? first;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      height: 70,
      child: AspectRatio(
        aspectRatio: size.width / (size.height / 1.2),
        child: TextField(
          autofocus: false,
          onChanged: (value) {
            if (value.length == 1 && last == false) {
              FocusScope.of(context).nextFocus();
            }
            if (value.length == 0 && first == false) {
              FocusScope.of(context).previousFocus();
            }
          },
          showCursor: false,
          readOnly: false,
          textAlign: TextAlign.center,
          style: GlobalFontStyle.productPriceFontStyle(context),
          keyboardType: TextInputType.number,
          maxLength: 1,
          decoration: InputDecoration(
            counter: const Offstage(),
            filled: true,
            enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(width: 2, color: Colors.black12),
                borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 2, color: ColorConstraint.appSecondaryColor),
                borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
    );
  }
}
