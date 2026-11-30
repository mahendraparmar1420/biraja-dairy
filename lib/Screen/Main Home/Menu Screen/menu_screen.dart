import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Screen/Login/login_screen.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/show_All_Address.dart';
import 'package:milk_basket/Screen/edit_profile/api/bloc/user_logout_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/order_history/order_history.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import '../../../Constraint/font_style_fix.dart';
import '../../../Constraint/shared_prefrence_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/menu_screen_build_row.dart';
import '../../../main.dart';
import '../../Farmer Screen/Menu Screen/show_all_address_menu.dart';

class MenuScreen extends StatefulWidget {
  final VoidCallback? onMenu;
  final VoidCallback? mn;
  // final VoidCallback onhistory;

  const MenuScreen({Key? key,  this.onMenu, this.mn,
    // required this.onhistory
  }) : super(key: key);

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}



class _MenuScreenState extends State<MenuScreen> {

  UserLogoutBloc userLogoutBloc = UserLogoutBloc();




  @override
  void initState() {
    super.initState();
    listenUserLogout();
  }

  /// Listen User Logout
  listenUserLogout() {
    userLogoutBloc.userLogoutState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          value.data!.data!.message!.message!.showToast(context);
          // AppUtils.nextScreenBackRemove(context, LoginScreen(userRole: StringConstraint.user));
          Navigator.of(context, rootNavigator: true)
              .pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return  LoginScreen(userRole: StringConstraint.user);
                },
              ),
                  (_) => false, );
          SharedPreference.localStorage.setString(SharedPrefConstraint.token,"");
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
      // bottomNavigationBar: CustomBottomNaveMenu(index: 2),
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
            img: 'assets/images/edit_profile.png',
            labelName: StringConstraint.editProfile,
            onTap: widget.onMenu,
          ),
          const Divider(
            color: ColorConstraint.appDivider,
          ),
          ///show all Address
          MenuScreenBuildRow(
            img: 'assets/images/address.png',
            labelName: StringConstraint.userAddress,
            onTap:
            widget.mn
                // (){
                // AppUtils.nextScreen(context, ShowAllAddressMenu());
            // },
            // () =>
            // AppUtils.nextScreen(context, const ProfileFarmerScreen()),
          ),
          const Divider(
            color: ColorConstraint.appDivider,
          ),
          ///Order History
          MenuScreenBuildRow(
            img: 'assets/images/oder_history.png',
            labelName: StringConstraint.orderHistory,
            onTap:
            // widget.onhistory,

            () =>
                 AppUtils.nextScreen(context,  OrderHistoryScreen()),
          ),
          const Divider(
            color: ColorConstraint.appDivider,
          ),




          ///Logout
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
                              userLogoutBloc.userLogout();
                              listenUserLogout();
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
