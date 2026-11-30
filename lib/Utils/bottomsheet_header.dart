import 'package:flutter/material.dart';

import '../Constraint/font_style_fix.dart';

class BottomSheetHeader extends StatelessWidget {
  BottomSheetHeader({
    Key? key,
    required this.size,
    required this.onTap,
    required this.text,
    this.showFilterIcon,  this.onFilterTapped,
  }) : super(key: key);

  final Size size;
  final GestureTapCallback onTap;
  final GestureTapCallback? onFilterTapped;

  final String text;
  final bool? showFilterIcon;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
      child: SizedBox(
        height: size.height * 0.08,
        width: size.width,
        child: LayoutBuilder(builder: (context, constraint) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: GlobalFontStyle.productQuantityFontStyle(context)
              ),
              Container(
                child: Row(
                  children: [
                    InkWell(
                        onTap: onTap,
                        child: Icon(
                          Icons.close,
                          size: constraint.maxWidth * 0.1,
                        )),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
