
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';

class GlobalInvoiceButton extends StatefulWidget {
  const GlobalInvoiceButton({
    Key? key,
    this.height,
    this.width,
    this.color,
    required this.buttonName,
    this.borderColor = Colors.white,
    this.borderWidth = 0.0,
    this.fontSize,
    this.textColor,
    this.onTap,
  }) : super(key: key);

  final double? height;
  final double? width;
  final double borderWidth;
  final Color? color;
  final Color borderColor;
  final String buttonName;
  final double? fontSize;
  final Color? textColor;
  final GestureTapCallback? onTap;

  @override
  State<GlobalInvoiceButton> createState() => _GlobalInvoiceButtonState();
}

class _GlobalInvoiceButtonState extends State<GlobalInvoiceButton> {


  @override
  Widget build(BuildContext context) {
    Size size =MediaQuery.of(context).size;
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        height: widget.height,
        width: widget.width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(size.height * 0.01),
          border: Border.all(
            color: widget.borderColor,
            width: widget.borderWidth,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.picture_as_pdf,color: ColorConstraint.appPrimaryColor),
            SizedBox(
              width: size.width * 0.04,
            ),
            Text(
              widget.buttonName,
              style: GlobalFontStyle.buttonFontStyle(context, size.width * 0.04),
            ),
          ],
        ),
      ),
    );
  }
}
