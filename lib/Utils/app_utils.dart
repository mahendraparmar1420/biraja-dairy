///File name : app_utils.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : screen navigator function

import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:toast/toast.dart';

import 'custom_loader.dart';


extension StringToast on String{
  showToast(BuildContext context) {
    ToastContext().init(context);
    Toast.show(this,
        duration: 2,
        backgroundColor: Colors.grey.shade300,
        textStyle: TextStyle(
            color: Colors.black,
            fontSize: MediaQuery.of(context).size.width * 0.04),
        gravity: Toast.center);
  }


}


RegExp validatePassword = RegExp( r'^(?=.*?[a-z])(?=.*?[0-9]).{6,}$');

RegExp mobileValidator = RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)');


RegExp emailValidator = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');


class AppUtils{

  AppUtils._privateConstructor();

  static final AppUtils instance = AppUtils._privateConstructor();
  bool _isProgressDialogShowing = false;


  void showMessage(String message, Color color, ScaffoldState state) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: color,
    );
  }

  void hideProgress(BuildContext context) {
    if (_isProgressDialogShowing) {
      _isProgressDialogShowing = !_isProgressDialogShowing;
      Navigator.of(context).pop();
    }
  }


  void showProgress(BuildContext context) {
    if (!_isProgressDialogShowing) {
      _isProgressDialogShowing = !_isProgressDialogShowing;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const SimpleDialog(
            elevation: 0.0,
            backgroundColor: Colors.transparent,
            children: <Widget>[
              CustomLoader(
                size: 45,
              )
            ],
          );
          //return CircularProgressIndicator();
        },
      );
    }
  }



  nextScreens(context, page){
    return Navigator.push(context, MaterialPageRoute(builder: (context) => page,));
  }

  static nextScreen(context, page){
    return Navigator.push(context, MaterialPageRoute(builder: (context) => page,));
  }
  static backScreen(context){
    return Navigator.pop(context);
  }
  static nextScreenBackRemove(context, page){
    return Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => page,), (route) => false);
  }

  static nextScreenReplace(context,page){
    return Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>page)
    );
  }
}