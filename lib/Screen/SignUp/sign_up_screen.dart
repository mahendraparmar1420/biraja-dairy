import 'dart:io';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Login/login_screen.dart';
import 'package:milk_basket/Screen/Otp/otp_screen.dart';
import 'package:milk_basket/Screen/SignUp/Api/signup_request.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/globalTextFiled.dart';
import '../../Constraint/color_constraint.dart';
import '../../Constraint/shared_preference.dart';
import '../../Constraint/shared_prefrence_constraint.dart';
import '../../Utils/GlobalSighnUpText.dart';
import '../../Utils/globalButton.dart';
import '../../main.dart';
import 'Api/signup_bloc.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  bool _isObscure = true;

  void _togglePasswordVisibility() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }


  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  TextEditingController passWordController = TextEditingController();

  // SignupBloc signupBloc = SignupBloc();
  // SignUpRequest signupRequest = SignUpRequest();
  //
  // listenForSign() {
  //   signupBloc.signupState.listen((value) async {
  //     if (value.isCompleted()) {
  //       if (value.data!.data!.token != null) {
  //          "${value.data!.data!.message}".showToast(context);
  //         Navigator.pushReplacement<void, void>(
  //           context,
  //           MaterialPageRoute<void>(
  //             builder: (BuildContext context) =>  OtpScreen(phoneNo:mobileNoController.text.toString(),userRole: SharedPreference.localStorage.getString(SharedPreferenceConstraint.userRole).toString()),
  //           ),
  //         );
  //         SharedPreference.localStorage
  //             .setString(SharedPrefConstraint.token, value.data!.data!.token!);
  //         SharedPreference.localStorage.setString(
  //             SharedPrefConstraint.mrId, value.data!.data!.id!.toString());
  //         SharedPreference.localStorage.setString(
  //             SharedPrefConstraint.name,
  //             value.data!.data!.name == null
  //                 ? ''
  //                 : value.data!.data!.name.toString());
  //         SharedPreference.localStorage.setString(
  //             SharedPrefConstraint.mobile,
  //             value.data!.data!.mobile == null
  //                 ? ''
  //                 : value.data!.data!.mobile.toString());
  //         SharedPreference.localStorage.setString(
  //             SharedPrefConstraint.email, value.data!.data!.email.toString());
  //         setState(() {
  //           // indicator = false;
  //         });
  //       } else {
  //         // value.data!.data!.message.toString().showToast(context);
  //         setState(() {
  //           // indicator = false;
  //         });
  //       }
  //     }
  //     if (value.isError()) {
  //       StringConstraint.somethingWrong2.showToast(context);
  //       setState(() {
  //         // indicator = false;
  //       });
  //     }
  //   });
  // }

  String dropdownvalue = StringConstraint.user;
  var items = [
    StringConstraint.user,
    StringConstraint.farmer,
  ];
  String? selectedValue;

  @override
  void initState() {
    selectedValue = StringConstraint.user;
    SharedPreference.localStorage.setString(SharedPreferenceConstraint.userRole, selectedValue.toString());
    // listenForSign();
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.05, vertical: size.height * 0.04),
          child: Column(
            children: [
              SizedBox(height: size.height * 0.09),

              ///Sign UP Text
              Text(
                StringConstraint.signUP,
                style: GoogleFonts.roboto(
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w500,
                  color: ColorConstraint.appSecondaryColor,
                  fontSize: MediaQuery.of(context).size.width * 0.14,
                ),
              ),
              SizedBox(height: size.height * 0.03),

              ///Name
              GlobalTextFiled(
                  controller: nameController,
                  validate: (value) {},
                  maxLine: 1,
                  autofocus: true,
                  inputType: TextInputType.text,
                  titleName: StringConstraint.name,
                  hintName: StringHintConstraint.enterYourName,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.none,
                  inputFormatters: []),

              ///Mobile Number
              GlobalTextFiled(
                  controller: mobileNoController,
                  validate: (value) {},
                  maxLine: 1,
                  maxLength: 10,
                  autofocus: false,
                  inputType: TextInputType.number,
                  titleName: StringConstraint.mobileNo,
                  hintName: StringHintConstraint.enterYourMobileNo,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.none,
                  inputFormatters: []),

              ///Email ID
              GlobalTextFiled(
                  controller: emailIdController,
                  validate: (value) {},
                  maxLine: 1,
                  autofocus: false,
                  inputType: TextInputType.text,
                  titleName: StringConstraint.emailID,
                  hintName: StringHintConstraint.enterYourEmailID,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.none,
                  inputFormatters: []),

              ///Password
              // GlobalTextFiled(
              //     controller: passWordController,
              //     validate: (value) {},
              //     maxLine: 1,
              //     obscureText: _isObscure,
              //     autofocus: false,
              //     suffixIcon: GestureDetector(
              //       onTap: _togglePasswordVisibility,
              //       child: Icon(
              //         _isObscure ? Icons.visibility : Icons.visibility_off,
              //       ),
              //     ),
              //     inputType: TextInputType.visiblePassword,
              //     titleName: StringConstraint.passWorld,
              //     hintName: StringHintConstraint.enterYourPassWorld,
              //     textInputAction: TextInputAction.next,
              //     textCapitalization: TextCapitalization.none,
              //     inputFormatters: []),
              DropdownButtonHideUnderline(
                child: DropdownButton2<String>(
                  isExpanded: true,
                  hint:  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          'Select Item',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  items: items
                      .map((String item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ))
                      .toList(),
                  value: selectedValue,
                  onChanged: (String? value) {
                    setState(() {
                        selectedValue = value;
                       SharedPreference.localStorage.setString(SharedPreferenceConstraint.userRole, selectedValue.toString());
                     SharedPreference.localStorage.getString(SharedPreferenceConstraint.userRole);
                    });
                  },
                  buttonStyleData: ButtonStyleData(
                    height: size.height * 0.077,
                    // width: size.width * ,
                    padding: const EdgeInsets.only(right: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: Colors.black,
                      ),
                      color: Colors.grey.shade200,
                    ),

                  ),
                  iconStyleData:  const IconStyleData(
                    icon: Icon(
                      Icons.arrow_downward_rounded,
                    ),
                    iconSize: 14,
                    iconEnabledColor: Colors.black,
                    iconDisabledColor: Colors.grey,
                  ),
                  dropdownStyleData: DropdownStyleData(
                    maxHeight: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.grey.shade200,
                    ),
                    scrollbarTheme: ScrollbarThemeData(
                      radius: const Radius.circular(40),
                      thickness: MaterialStateProperty.all<double>(6),
                      thumbVisibility: MaterialStateProperty.all<bool>(true),
                    ),
                  ),
                  menuItemStyleData: const MenuItemStyleData(
                    height: 40,
                    padding: EdgeInsets.only(left: 14, right: 14),
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.03),

              ///SignUP Button
              GlobalButton(
                onTap: () async {
                  if (nameController.text.isEmpty) {
                    StringErrorConstraint.enterYourName.showToast(context);
                  } else if (mobileNoController.text.isEmpty) {
                    StringErrorConstraint.enterYourMobileNo.showToast(context);
                  } else if (!mobileValidator
                      .hasMatch(mobileNoController.text)) {
                    StringErrorConstraint.enterValidMobileN0.showToast(context);
                  } else if (emailIdController.text.isEmpty) {
                    StringErrorConstraint.enterYourEmail.showToast(context);
                  } else if (!emailValidator.hasMatch(emailIdController.text)) {
                    StringErrorConstraint.enterValidEmail.showToast(context);
                  } else {
                    // signupRequest.name = nameController.text;
                    // signupRequest.mobile = mobileNoController.text;
                    // signupRequest.email = emailIdController.text;
                    // signupRequest.password = passWordController.text;
                    // signupRequest.token = "aaa";
                    // signupRequest.deviceType =
                    //     Platform.isIOS ? "ios" : "android";
                    // signupBloc.signupDS(signupRequest: signupRequest,
                    //     userRole: SharedPreference.localStorage.getString(SharedPreferenceConstraint.userRole));
                    AppUtils.nextScreen(context, OtpScreen(
                        userRole:  SharedPreference.localStorage.getString(SharedPreferenceConstraint.userRole).toString(),
                        name:  nameController.text,
                        email: emailIdController.text,
                        // mobile: mobileNoController.text,
                        password: "qbc1234w",
                        phoneNo: mobileNoController.text,
                      screen: "RegisterScreen",

                    ));

                  }
                },
                buttonName: StringConstraint.continueButton,
                height: size.height * 0.06,
                width: size.width * 0.4,
                color: ColorConstraint.appSecondaryColor,
                borderColor: ColorConstraint.appSecondaryColor,
                borderWidth: size.height * 0.004,
                fontSize: size.height * 0.026,
                textColor: ColorConstraint.appPrimaryColor,
              ),

              SizedBox(
                height: size.height * 0.015,
              ),
              GlobalSignUpText(
                size: size,
                text: StringConstraint.alreadyHaveAnAccount,
                text2: StringConstraint.signIN,
                onTap: () {
                  AppUtils.nextScreenBackRemove(context,  LoginScreen(userRole: StringConstraint.user,));
                  SharedPreference.localStorage.setString(SharedPreferenceConstraint.userRole, StringConstraint.user);

                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
