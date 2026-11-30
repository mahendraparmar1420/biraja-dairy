///File name : font_style.dart
///Developer: Jigar Bhakhar
///Date: 4th May 2023
///Purpose : all app text style
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';

class GlobalFontStyle {
  static appBarFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w500,
      color: ColorConstraint.appSecondaryColor,
      fontSize: MediaQuery.of(context).size.width * 0.065,
    );
  }

  static categoryFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      color: ColorConstraint.appBlackColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      fontSize: MediaQuery.of(context).size.width * 0.05,
    );
  }

  static orderRequestTabBarFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      color: ColorConstraint.appPrimaryColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      fontSize: MediaQuery.of(context).size.width * 0.05,
    );
  }

  ///----------------- Product View Style --------------------------------
  static productTitleFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      color: ColorConstraint.appBlackColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w600,
      fontSize: MediaQuery.of(context).size.width * 0.045,
    );
  }

  static productTitleFontStyle1(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w300,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.045,
    );
  }

  static productQuantityFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.038,
    );
  }

  static productDetailsFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.040,
    );
  }

  static productDescFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.04,
    );
  }
  static productDescFontStyle1(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.035,
    );
  }

  static productPriceFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w700,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.05,
    );
  }
  ///--------------- Button Text Style --------------------------

  static buttonFontStyle(BuildContext context, size) {
    return GoogleFonts.roboto(
      color: ColorConstraint.appPrimaryColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w600,
      fontSize: size,
    );
  }


  static similarLightColorFontStyle(BuildContext context){
    return GoogleFonts.roboto(
      color: Colors.black45,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.normal,
        fontSize: MediaQuery.of(context).size.width * 0.045,

    );
  }

  //-------------------- order details --------------------------------
  static orderDetailsTextSpanStyle(BuildContext context){
    return GoogleFonts.roboto(
      color: ColorConstraint.appBlackColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.bold,
      fontSize: MediaQuery.of(context).size.width * 0.045,
    );
  }

  ///-------------------- Payment History Style -----------------------------
  static paymentHistoryTitleFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      color: ColorConstraint.appBlackColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w600,
      fontSize: MediaQuery.of(context).size.width * 0.05,
    );
  }

  static paymentHistoryDescFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w500,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.03,
    );
  }
  static paymentHistoryStatusFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      color: ColorConstraint.appPrimaryColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w600,
      fontSize: MediaQuery.of(context).size.width * 0.04,
    );
  }
  static paymentPriceFontStyle(BuildContext context){
    return GoogleFonts.roboto(
      color: ColorConstraint.appBlackColor,
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w600,
      fontSize: MediaQuery.of(context).size.width * 0.07,
    );
  }
  static productFirstLetterFontStyle(BuildContext context) {
    return GoogleFonts.roboto(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w700,
      color: ColorConstraint.appBlackColor,
      fontSize: MediaQuery.of(context).size.width * 0.1,
    );
  }

}
