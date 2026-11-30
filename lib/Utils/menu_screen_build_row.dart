import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_style_fix.dart';
class MenuScreenBuildRow extends StatelessWidget {
  const MenuScreenBuildRow({
    Key? key,
    required this.img,
    required this.labelName,
    this.onTap,
  }) : super(key: key);
  final String img;
  final String labelName;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.only(top:size.height*0.005,right:size.height*0.009,left:size.height*0.009,bottom:size.height*0.005),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: size.height*0.06,
                    width: size.width*0.13,
                    padding: EdgeInsets.symmetric(vertical : size.height * 0.01,horizontal: size.width*0.01),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(size.height*0.009),
                        color: ColorConstraint.appSecondaryColor
                    ),
                    child: Image.asset(img,
                      color: ColorConstraint.appPrimaryColor,
                    ),
                  ),
                  SizedBox(width:size.width*0.03),
                  Text(labelName,style: GlobalFontStyle.categoryFontStyle(context),),
                ],
              ),
              Icon(Icons.arrow_forward_ios_outlined,color: ColorConstraint.appSecondaryColor,),
            ],
          ),
        )
    );
  }
}