import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:milk_basket/Utils/app_utils.dart';

import 'Constraint/color_constraint.dart';
import 'Utils/button_ui.dart';
import 'internet_checker.dart';

class NoInternet extends StatefulWidget {
  const NoInternet({Key? key}) : super(key: key);

  @override
  State<NoInternet> createState() => _NoInternetState();
}

class _NoInternetState extends State<NoInternet> {
  @override
  void initState() {
    super.initState();
    // InternetConnectionChecker().onStatusChange.listen((event) {
    //   if (event == InternetConnectionStatus.connected) {
    //     Navigator.pop(context);
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: ColorConstraint.appColor1,
          title: Text(
            "No Internet",
            style: TextStyle(
                // fontFamily: AppFont.roboto,
                letterSpacing: 0.5,
                fontSize: size.width * 0.055,
                fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SizedBox(
            //   height: size.height * 0.02,
            // ),
            // Text("Oops..!",
            //     style: TextStyle(
            //         fontFamily: AppFont.roboto,
            //         fontSize: size.width * 0.08)),
            SizedBox(height: size.height * 0.02),
            // Container(
            //   height: 240,
            //   width: size.width,
            //   child: Image.asset(
            //     'asset/noInternet.jpg',
            //   ),
            // ),

            // SizedBox(height: defaultPadding * 2,),
            SizedBox(
              height: size.height * 0.02,
            ),
            Center(
              child: Text(
                "YOU ARE OFFLINE",
                style: TextStyle(
                    // fontFamily: AppFont.roboto,
                    fontSize: size.width * 0.08),
              ),
            ),
            SizedBox(height: size.height * 0.02),
            ButtonUI(
              textSize: size.width * 0.04,
              height: size.height * 0.06,
              width: size.width * 0.3,
              text: "Check Again",
              textColor: Colors.white,
              cardBackgroundColor: ColorConstraint.appColor1,
              isIcon: false,
              onTap: () async {
                if (await statusChecker() ==
                    InternetConnectionStatus.connected) {
                  Navigator.pop(context);
                  // Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //         builder: (context) => CalendarView()));
                } else {
                  "No Internet".showToast(context);
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
