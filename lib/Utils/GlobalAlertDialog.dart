import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_utils.dart';

///File name : globalButton.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : Global button View



class GlobalAlert extends StatelessWidget {

  const GlobalAlert({
    Key? key,

    this.onpress,
  }) : super(key: key);


  final GestureTapCallback? onpress;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return
      AlertDialog(
        title: Center(child: Text("Alert")),
        contentPadding: EdgeInsets.all(15),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("You can only add products from one farmer at a time."),
          ],
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: onpress,
                style: ElevatedButton.styleFrom(
                  primary: Colors.white, // Button color
                  onPrimary: Colors.black, // Text color
                  side: BorderSide(color: Colors.black), // Border color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20), // Rounded shape
                  ),
                  minimumSize: Size(85, 0), // Decrease button width
                ),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: const Text("Ok"),
                ),
              ),
              SizedBox(width: size.width * 0.1),
              ElevatedButton(
                onPressed: () {
                  AppUtils.backScreen(context);
                },
                style: ElevatedButton.styleFrom(
                  primary: Colors.red, // Button color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20), // Rounded shape
                  ),
                  minimumSize: Size(85, 0), // Decrease button width
                ),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: const Text("Cancel"),
                ),
              ),
            ],
          ),
          SizedBox(height: size.height * 0.015),
        ],
      );
  }
}
