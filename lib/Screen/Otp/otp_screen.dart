import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/bottombar_screen.dart';
import 'package:milk_basket/Utils/farmer_bottombar_screen.dart';
import 'package:milk_basket/main.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'dart:io';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/shared_preference.dart';
import '../../Constraint/shared_prefrence_constraint.dart';
import '../../Constraint/string_constraint.dart';
import '../../Utils/globalButton.dart';
import '../../Utils/otp_Field.dart';
import '../Login/Api/login_bloc.dart';
import '../Login/Api/login_request.dart';
import '../SignUp/Api/signup_bloc.dart';
import '../SignUp/Api/signup_request.dart';

class OtpScreen extends StatefulWidget {
  String? phoneNo;
  String userRole;
  String? name;
  String? mobile;
  String? email;
  String? password;
  String? screen;

  OtpScreen(
      {Key? key,
      this.phoneNo,
      required this.userRole,
      this.name,
      this.email,
      this.mobile,
      this.password,
      this.screen})
      : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController pinputController = TextEditingController();
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  LoginBloc loginBloc = LoginBloc();
  LoginRequest loginRequest = LoginRequest();


  listenForLogin() {
    loginBloc.loginState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.token != null) {
          "${value.data!.data!.message}".showToast(context);
          if (widget.userRole == StringConstraint.user) {
            AppUtils.nextScreenBackRemove(
                context,
                BottomBarWidget());
          } else {
            AppUtils.nextScreenBackRemove(
                context,
                BottomBarFarmerWidget());
          }
          SharedPreference.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.mrId, value.data!.data!.id!.toString());
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.name,
              value.data!.data!.name == null
                  ? ''
                  : value.data!.data!.name.toString());
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.mobile,
              value.data!.data!.mobile == null
                  ? ''
                  : value.data!.data!.mobile.toString());
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.email, value.data!.data!.email.toString());
          setState(() {
            // indicator = false;
          });
        } else {
          value.data!.data!.message.toString().showToast(context);
          setState(() {
            // indicator = false;
          });
        }
      }
      if (value.isError()) {
        // StringConstraint.somethingWrong2.showToast(context);
        value.data!.data!.message.toString().showToast(context);
        setState(() {
          // indicator = false;
        });
      }
    });
  }

  SignupBloc signupBloc = SignupBloc();
  SignUpRequest signupRequest = SignUpRequest();

  listenForSign() {
    signupBloc.signupState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.token != null) {
          "${value.data!.data!.message}".showToast(context);
          // Navigator.pushReplacement<void, void>(
          //   context,
          //   MaterialPageRoute<void>(
          //     builder: (BuildContext context) =>  OtpScreen(phoneNo:mobileNoController.text.toString(),userRole: SharedPreference.localStorage.getString(SharedPreferenceConstraint.userRole).toString()),
          //   ),
          // );
          if (widget.userRole == StringConstraint.user) {
            AppUtils.nextScreenBackRemove(
                context,
                BottomBarWidget());
          } else {
            AppUtils.nextScreenBackRemove(
                context,
                BottomBarFarmerWidget());
          }
          SharedPreference.localStorage
              .setString(SharedPrefConstraint.token, value.data!.data!.token!);
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.mrId, value.data!.data!.id!.toString());
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.name,
              value.data!.data!.name == null
                  ? ''
                  : value.data!.data!.name.toString());
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.mobile,
              value.data!.data!.mobile == null
                  ? ''
                  : value.data!.data!.mobile.toString());
          SharedPreference.localStorage.setString(
              SharedPrefConstraint.email, value.data!.data!.email.toString());
          setState(() {
            // indicator = false;
          });
        } else {
          // value.data!.data!.message.toString().showToast(context);
          setState(() {
            // indicator = false;
          });
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong2.showToast(context);
        setState(() {
          // indicator = false;
        });
      }
    });
  }

  @override
  void initState() {
    SharedPreference.localStorage
        .setString(SharedPreferenceConstraint.userRole, widget.userRole);
    listenForSign();
    if (widget.phoneNo != "+917574924520" || widget.phoneNo != "7574924520") {
      _verifyPhone();
      _checkStaticLogin();
    }

    //
    listenForLogin();
    super.initState();
  }

  final FirebaseAuth auth = FirebaseAuth.instance;
  dynamic _verificationCode;

  ///Resend OTP Timer

  OtpTimerButtonController controller = OtpTimerButtonController();

  _requestOtp(verifyPhone) {
    controller.loading();
    Future.delayed(const Duration(seconds: 2), () {
      controller.startTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      key: _scaffoldKey,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.04,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              StringConstraint.otpVerification,
              style: GoogleFonts.roboto(
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w500,
                color: ColorConstraint.appSecondaryColor,
                fontSize: MediaQuery.of(context).size.width * 0.12,
              ),
            ),
            SizedBox(height: size.height * 0.03),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///Enter Your OTP
                Text(
                  // StringHintConstraint.enterYourOTP,
                  "${StringHintConstraint.enterYourOTP} +91${widget.phoneNo}",
                  style: GoogleFonts.nunito(
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w500,
                    color: ColorConstraint.appBlackColor,
                    fontSize: MediaQuery.of(context).size.width * 0.055,
                  ),
                ),
                SizedBox(height: size.height * 0.03),

                ///OTP
                PinPutController(
                  controller: pinputController,
                  size: size,
                  onCompleted: (val) async {
                    await _checkStaticLogin();
                  },
                ), // Row(
              ],
            ),
            SizedBox(height: size.height * 0.03),

            ///Otp verify button
            GlobalButton(
              onTap: () async {
                await _checkStaticLogin();
              },
              buttonName: StringConstraint.confirmButton,
              //height: size.height*0.06,
              width: size.width * 0.4,
              color: ColorConstraint.appSecondaryColor,
              borderColor: ColorConstraint.appSecondaryColor,
              borderWidth: size.height * 0.004,
              fontSize: size.height * 0.026,
              textColor: ColorConstraint.appPrimaryColor,
            ),
            SizedBox(
              height: size.height * 0.01,
            ),
            OtpTimerButton(
                controller: controller,
                backgroundColor: Colors.black,
                buttonType: ButtonType.text_button,
                onPressed: () => _requestOtp(_verifyPhone()),
                text: Text(
                  "Resend OTP",
                  style: TextStyle(
                      color: ColorConstraint.appSecondaryColor,
                      fontSize: size.width * 0.045),
                ),
                duration: 30),
          ],
        ),
      ),
    );
  }

  _checkStaticLogin() async {
    setState(() {});
    try {
      // if (widget.phoneNo == "+910987654321" || widget.phoneNo == "0987654321")
      // if (widget.phoneNo == "+917016164767" || widget.phoneNo == "7016164767")
      // if (widget.phoneNo == "+919537607743" || widget.phoneNo == "9537607743")
      // if (widget.phoneNo == "+919408811051" || widget.phoneNo == "9408811051")
      if (widget.phoneNo == "+919537607743" || widget.phoneNo == "9537607743"
      || widget.phoneNo == "+918155868675" || widget.phoneNo == "8155868675" ||
          widget.phoneNo == "+919909274230" || widget.phoneNo == "9909274230" ||
          widget.phoneNo == "+918155868675" || widget.phoneNo == "8155868675" ||
          widget.phoneNo == "+917096712965" || widget.phoneNo == "7096712965" ||
          widget.phoneNo == "+918347270503" || widget.phoneNo == "8347270503" ||
          widget.phoneNo == "+919012345678" || widget.phoneNo == "9012345678" ||
          widget.phoneNo == "+919408811051" || widget.phoneNo == "9408811051"
          ) {
        if (pinputController.text == "123456" &&
            widget.screen == "RegisterScreen") {
          print("name=====${widget.name}");
          print("phoneno====${widget.phoneNo}");
          print("email====${widget.email}");
          print("pass=====${widget.password}");
          print("=============== Register");
          signupRequest.name = widget.name;
          signupRequest.mobile = widget.phoneNo;
          signupRequest.email = widget.email;
          signupRequest.password = widget.password;
          signupRequest.token = "aaa";
          signupRequest.deviceType = Platform.isIOS ? "ios" : "android";
          signupBloc.signupDS(
              signupRequest: signupRequest,
              userRole: SharedPreference.localStorage
                  .getString(SharedPreferenceConstraint.userRole));
        } else if (pinputController.text == "123456") {
          loginRequest.mobile = widget.phoneNo;
          loginRequest.token = "aaa";
          loginRequest.deviceType = Platform.isIOS ? "ios" : "android";
          loginBloc.loginDS(
              loginRequest: loginRequest, userRole: widget.userRole);
          print("=============== login");
          listenForLogin();
          StringErrorConstraint.otpVerified.showToast(context);
        } else {
          // StringErrorConstraint.otpInValid.showToast(context);
        }
      } else {
        await _manuallyVerify(pinputController.text);
        }
    } catch (e) {
      setState(() {});
    }
    setState(() {});
  }

  _manuallyVerify(pin) async {
    setState(() {});
    try {
      await FirebaseAuth.instance
          .signInWithCredential(PhoneAuthProvider.credential(
              verificationId: _verificationCode, smsCode: pin))
          .then((value) async {
        if (value.user != null && widget.screen == "RegisterScreen") {
          print("name=====${widget.name}");
          print("phoneno====${widget.phoneNo}");
          print("email====${widget.email}");
          print("pass=====${widget.password}");
          print("=============== Register");
          signupRequest.name = widget.name;
          signupRequest.mobile = widget.phoneNo;
          signupRequest.email = widget.email;
          signupRequest.password = widget.password;
          signupRequest.token = "aaa";
          signupRequest.deviceType = Platform.isIOS ? "ios" : "android";
          signupBloc.signupDS(
              signupRequest: signupRequest,
              userRole: SharedPreference.localStorage
                  .getString(SharedPreferenceConstraint.userRole));
        } else {
          _scaffoldKey;
          loginRequest.mobile = widget.phoneNo;
          loginRequest.token = "aaa";
          loginRequest.deviceType = Platform.isIOS ? "ios" : "android";
          loginBloc.loginDS(
              loginRequest: loginRequest, userRole: widget.userRole);
          print("=============== login");

          StringErrorConstraint.otpVerified.showToast(context);
        }
      });
    } catch (e) {
      debugPrint("Auto Verify error : $e");
      setState(() {});
      FocusScope.of(context).unfocus();
      StringErrorConstraint.otpInValid.showToast(context);
    }
    setState(() {});
  }

  /// Automatic
  _verifyPhone() async {
    setState(() {});
    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: "+91${widget.phoneNo.toString()}",
          // '${widget.phone}',
          verificationFailed: (FirebaseAuthException e) {
            debugPrint(e.message.toString());
          },
          codeSent: (String verificationID, var resendToken) {
            setState(() {
              _verificationCode = verificationID;
              debugPrint(_verificationCode.toString());
            });
          },
          codeAutoRetrievalTimeout: (String verificationID) {
            //ToDo Crash hare mounted state
            setState(() {
              _verificationCode = verificationID;
            });
          },
          verificationCompleted: (PhoneAuthCredential credential) async {
            await FirebaseAuth.instance
                .signInWithCredential(credential)
                .then((value) async {
              if (value.user != null && widget.screen == "RegisterScreen") {
                setState(() {
                  pinputController.value = pinputController.value.copyWith(
                    text: credential.smsCode.toString(),
                  );
                });

                print("name=====${widget.name}");
                print("phoneno====${widget.phoneNo}");
                print("email====${widget.email}");
                print("pass=====${widget.password}");
                print("=============== Register");
                signupRequest.name = widget.name;
                signupRequest.mobile = widget.phoneNo;
                signupRequest.email = widget.email;
                signupRequest.password = widget.password;
                signupRequest.token = "aaa";
                signupRequest.deviceType = Platform.isIOS ? "ios" : "android";
                signupBloc.signupDS(
                    signupRequest: signupRequest,
                    userRole: SharedPreference.localStorage
                        .getString(SharedPreferenceConstraint.userRole));
                print("=============== login");
              } else {
                loginRequest.mobile = widget.phoneNo;
                loginRequest.token = "aaa";
                loginRequest.deviceType = Platform.isIOS ? "ios" : "android";
                loginBloc.loginDS(
                    loginRequest: loginRequest, userRole: widget.userRole);
                StringErrorConstraint.otpVerified.showToast(context);
              }
            });
          },
          timeout: const Duration(seconds: 0));
    } catch (e) {
      setState(() {});
    }
    setState(() {});
  }
}
