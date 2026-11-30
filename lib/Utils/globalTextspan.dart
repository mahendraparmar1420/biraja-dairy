import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';

class GlobalTextSpan extends StatelessWidget {
  const GlobalTextSpan({
    super.key,
    this.boldtext,
    this.simpletext,
  });
  final String? boldtext;
  final String? simpletext;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
              text: boldtext, style: GlobalFontStyle.orderDetailsTextSpanStyle(context)),
          TextSpan(text: simpletext,style: GlobalFontStyle.similarLightColorFontStyle(context))
        ],
      ),
    );
  }
}
