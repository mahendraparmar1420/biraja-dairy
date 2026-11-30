import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../Constraint/color_constraint.dart';



class PinPutController extends StatelessWidget {
  const PinPutController({
    Key? key,
    required this.controller,
    required this.size,
    required this.onCompleted,
  }) : super(key: key);

  final TextEditingController controller;
  final Size size;
  final Function(String code) onCompleted;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 5,
      child: Pinput(
        pinAnimationType: PinAnimationType.slide,
        length: 6,
        controller: controller,
        defaultPinTheme: PinTheme(
          height: size.height * 0.08,
          width: size.width * 0.16,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(05),
          ),
          // textStyle: TextStyleConstraint().lufgaRegularFontStyle(
          //     size: size,
          //     color: Colors.black,
          //     fontSize: FontConstraint.largerFont,
          //     underline: false,
          //     bold: false,
          //     italic: false),
        ),
        onCompleted: onCompleted,
        focusedPinTheme: PinTheme(
          height: size.height * 0.08,
          width: size.width * 0.16,
          constraints: BoxConstraints.loose(size),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(05),
            border: Border.all(
              color: ColorConstraint.appPrimaryColor,
            ),
          ),
          // textStyle: TextStyleConstraint().lufgaRegularFontStyle(
          //     size: size,
          //     color: Colors.black,
          //     fontSize: FontConstraint.largerFont,
          //     underline: false,
          //     bold: false,
          //     italic: false),
        ),
        errorPinTheme: PinTheme(
          height: size.height * 0.08,
          width: size.width * 0.16,
          constraints: BoxConstraints.loose(size),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(05),
            border: Border.all(
              color: Colors.red,
            ),
          ),
          // textStyle: TextStyleConstr(
          //     size: size,
          //     color: Colors.black,
          //     fontSize: FontConstraint.largerFont,
          //     underline: false,
          //     bold: false,
          //     italic: false),
        ),

      ),
    );
  }
}
