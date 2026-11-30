import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';

class ShowDialogQr extends StatefulWidget {
  const ShowDialogQr({Key? key}) : super(key: key);

  @override
  State<ShowDialogQr> createState() => _ShowDialogQrState();
}

class _ShowDialogQrState extends State<ShowDialogQr> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstraint.appSecondaryColor,
      body:Column(
        children: [],
      )

    );
  }
}
