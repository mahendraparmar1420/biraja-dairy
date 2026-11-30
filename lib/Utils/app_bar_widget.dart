///File name : app_bar_widget.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : app colors
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';

import '../Constraint/font_style_fix.dart';
class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    Key? key,
    required this.appName,
    this.onTap,this.icon,
  }) : super(key: key);
  final String appName;
  final GestureTapCallback? onTap;
  final IconData? icon;


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return AppBar(
      elevation: 0,
      backgroundColor:Colors.transparent,
      leading: InkWell(onTap: onTap,child: Icon(icon,color: ColorConstraint.appSecondaryColor,size: size.height*0.04,),),
      title: Text(appName,style: GlobalFontStyle.appBarFontStyle(context),),
      centerTitle: true,

    );
  }
}