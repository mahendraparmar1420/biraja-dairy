import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/shared_prefrence_constraint.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Login/farmer_login_screen.dart';
import 'package:milk_basket/Screen/SignUp/sign_up_screen.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/main.dart';
import '../../Constraint/shared_preference.dart';
import '../../Utils/GlobalSighnUpText.dart';
import '../../Utils/globalButton.dart';
import '../../Utils/globalTextFiled.dart';
import '../Otp/otp_screen.dart';

class LoginScreen extends StatefulWidget {
  String userRole;
   LoginScreen({Key? key,required this.userRole}) : super(key: key);

  static String verify = "";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController mobileNoController = TextEditingController();

  @override
  void initState() {
    SharedPreference.localStorage.setString(SharedPreferenceConstraint.userRole, StringConstraint.user);

    // TODO: implement initState
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorConstraint.appPrimaryColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width*0.05,vertical: size.height*0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ///Login Text
            Text(
              StringConstraint.logIn,
              style: GoogleFonts.roboto(
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w500,
                color: ColorConstraint.appSecondaryColor,
                fontSize: MediaQuery.of(context).size.width * 0.14,
              ),),
            SizedBox(height: size.height * 0.03),

            ///Mobile Number
            GlobalTextFiled(
                controller: mobileNoController,
                validate: (value) {
                  return null;
                },
                maxLine: 1,
                autofocus: false,
                maxLength: 10,
                inputType: TextInputType.number,
                titleName: StringConstraint.mobileNo,
                hintName: StringHintConstraint.enterYourMobileNo,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                inputFormatters: const []),
            SizedBox(height: size.height * 0.03),
            ///Login Button
            GlobalButton(
              onTap: () async  {
                if (mobileNoController.text.isEmpty) {
                  StringErrorConstraint.enterYourMobileNo.showToast(context);
                }
                else if (!mobileValidator
                    .hasMatch(mobileNoController.text)) {
                  StringErrorConstraint.enterValidMobileN0.showToast(context);
                }else{
                  AppUtils.nextScreenBackRemove(context,  OtpScreen(phoneNo: mobileNoController.text,
                  userRole: widget.userRole,screen: "LoginScreen",
                  ));
                  SharedPreference.localStorage.setString(SharedPreferenceConstraint.userRole,widget.userRole);

                }

              },
              buttonName: StringConstraint.continueButton,
              height: size.height*0.06,
              width: size.width*0.4,
              color: ColorConstraint.appSecondaryColor,
              borderColor: ColorConstraint.appSecondaryColor,
              borderWidth: size.height*0.004,
              fontSize: size.height*0.026,
              textColor: ColorConstraint.appPrimaryColor,
            ),
            SizedBox(height: size.height*0.002),
            GlobalLoginText(
              size: size,
              text: "",
              text2: StringConstraint.loginFarmer + StringConstraint.farmer,
              onTap: () {
                AppUtils.nextScreenBackRemove(context,  FarmerLoginScreen(userRole: StringConstraint.farmer,));
                SharedPreference.localStorage.setString(SharedPreferenceConstraint.userRole,StringConstraint.farmer,);

              },
            ),
            ///Sign UP Option
            GlobalSignUpText(
              size: size,
              text: StringConstraint.doNotHaveAnAccount,
              text2: StringConstraint.signUP,
              onTap: () {
                AppUtils.nextScreenBackRemove(context, const SignUpScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
