///File name : farmer_menu_screen.dart
///Developer: Parmar Mahendra
///Date: 7th June 2023
///Purpose : menu screen for farmer


import 'dart:math';

import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/shared_preference.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Profile%20Screen/farmer_profile_screen.dart';
import 'package:milk_basket/Screen/Login/farmer_login_screen.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/main.dart';
import '../../../Constraint/font_style_fix.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Logout/Api/farmer_logout_bloc.dart';
import '../../../Utils/CustomFarmerBottomNavMenu.dart';
import '../../../Utils/menu_screen_build_row.dart';

class MenuFarmerScreen extends StatefulWidget {
  final VoidCallback onNext;

  const MenuFarmerScreen({Key? key, required this.onNext}) : super(key: key);

  @override
  State<MenuFarmerScreen> createState() => _MenuFarmerScreenState();
}

class _MenuFarmerScreenState extends State<MenuFarmerScreen> {
  FarmerLogoutBloc farmerLogoutBloc = FarmerLogoutBloc();

  @override
  void initState() {
    super.initState();
    listenFarmerLogout();
  }

  /// Listen User Logout
  listenFarmerLogout() {
    farmerLogoutBloc.farmerLogoutState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          value.data!.data!.message!.message!.showToast(context);
          SharedPreference.localStorage.setString(SharedPreferenceConstraint.token, "");
          // AppUtils.nextScreen(context, FarmerLoginScreen(userRole: StringConstraint.farmer));
          Navigator.of(context, rootNavigator: true)
              .pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return  FarmerLoginScreen(userRole: StringConstraint.farmer);
              },
            ),
                (_) => false, );
          if (mounted) {
            setState(() {});
          }
        } else {
          setState(() {
            value.data!.data!.message!.message!.showToast(context);

          });
        }
      }

      if (value.isError()) {
        print("::::::::${value.isError()}::::::::");
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      // bottomNavigationBar:CustomFarmerBottomNaveMenu(index: 3),

      body: Column(
        children: [
          AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: Text(StringConstraint.menu,
                style: GlobalFontStyle.appBarFontStyle(context)),
            centerTitle: true,
          ),
          ///Edit Profile
          MenuScreenBuildRow(
            img: 'assets/images/user-avatar.png',
            labelName: StringConstraint.editProfile,
            onTap: widget.onNext,
                // () =>
                // AppUtils.nextScreen(context, const ProfileFarmerScreen()),
          ),
          const Divider(
            color: ColorConstraint.appDivider,
          ),
          /// Logout
          MenuScreenBuildRow(
            img: 'assets/images/turn-off.png',
            labelName: StringConstraint.logOut,
            onTap: () {
              showDialog(context: context, builder: (context) =>

                  AlertDialog(
                    title: Center(child: Text("Logout")),
                    contentPadding: EdgeInsets.all(15),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Are you sure you want to logout?"),
                      ],
                    ),
                    actions: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              AppUtils.backScreen(context);
                            },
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
                              child: const Text("No"),
                            ),
                          ),
                          SizedBox(width: size.width * 0.1),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {});
                              farmerLogoutBloc.farmerLogout();
                              listenFarmerLogout();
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
                              child: const Text("Yes"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.015),
                    ],
                  )


                  // AlertDialog(
                  //
                  //   title: const Text("Logout"),
                  //   content: Column(
                  //     mainAxisSize: MainAxisSize.min,
                  //     children: [
                  //       const Divider(thickness: 1),
                  //       SizedBox(height: size.height * 0.01),
                  //
                  //       const Text("Are you sure, do you want to logout?"),
                  //       SizedBox(height: size.height * 0.01),
                  //
                  //       const Divider(thickness: 1),
                  //
                  //     ],
                  //   ),
                  //   actions: <Widget>[
                  //     Row(
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //         ElevatedButton(
                  //           onPressed: () {
                  //             AppUtils.backScreen(context);
                  //           },
                  //           style: ElevatedButton.styleFrom(
                  //             primary: Colors.white, // Button color
                  //             onPrimary: Colors.black, // Text color
                  //             side: BorderSide(color: Colors.black), // Border color
                  //           ),
                  //           child: Container(
                  //             padding: const EdgeInsets.all(14),
                  //             child: const Text("No"),
                  //           ),
                  //         ),
                  //         SizedBox(width: size.width * 0.06,),
                  //         ElevatedButton(
                  //           onPressed: () {
                  //             setState(() {});
                  //             farmerLogoutBloc.farmerLogout();
                  //             listenFarmerLogout();
                  //           },
                  //           style: ElevatedButton.styleFrom(
                  //             primary: Colors.red, // Button color
                  //           ),
                  //           child: Container(
                  //             padding: const EdgeInsets.all(14),
                  //             child: const Text("Yes"),
                  //           ),
                  //         ),
                  //       ],
                  //     )
                  //
                  //   ],
                  // )

              );
            },
          ),
          const Divider(
            color: ColorConstraint.appDivider,
          ),
        ],
      ),
    );
  }
}
