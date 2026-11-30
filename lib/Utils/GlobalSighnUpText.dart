import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Constraint/color_constraint.dart';

  class GlobalSignUpText extends StatelessWidget {
     GlobalSignUpText({
      super.key,
      required this.size,
      this.text,
      this.onTap,
       this.text2
    });

    String? text;
    final Size size;
    VoidCallback? onTap;
    String? text2;

    @override
    Widget build(BuildContext context) {
      return Padding(
        padding:  EdgeInsets.symmetric(vertical: size.height * 0.011),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                text!,
                style: GoogleFonts.roboto(
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w500,
                  color: ColorConstraint.appBlackColor,
                  fontSize: MediaQuery.of(context).size.width * 0.05,
                )),
            SizedBox(width: size.width * 0.013,),
            InkWell(
                onTap: onTap,
                child: Text(
                  text2!,
                  style: GoogleFonts.roboto(
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w500,
                    color: ColorConstraint.appSecondaryColor,
                    fontSize: MediaQuery.of(context).size.width * 0.05,
                  ),
                )),
          ],
        ),
      );
    }
  }

class GlobalLoginText extends StatelessWidget {
  GlobalLoginText({
    super.key,
    required this.size,
    this.text,
    this.onTap,
    this.text2
  });

  String? text;
  final Size size;
  VoidCallback? onTap;
  String? text2;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: size.height * 0.011),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
              text!,
              style: GoogleFonts.roboto(
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w500,
                color: ColorConstraint.appBlackColor,
                fontSize: MediaQuery.of(context).size.width * 0.05,
              )),
          SizedBox(width: size.width * 0.013,),
          InkWell(
              onTap: onTap,
              child: Text(
                text2!,
                style: GoogleFonts.roboto(
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w500,
                  color: ColorConstraint.appSecondaryColor,
                  fontSize: MediaQuery.of(context).size.width * 0.05,
                ),
              )),
        ],
      ),
    );
  }
}
