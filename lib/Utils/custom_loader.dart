import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomLoader extends StatefulWidget {
  final double size;

  const CustomLoader({Key? key, required this.size}) : super(key: key);

  @override
  _State createState() => _State();
}

class _State extends State<CustomLoader> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return LoadingAnimationWidget.hexagonDots(
      color: Colors.black,
      size: size.width * 0.15,
    );
  }
}
