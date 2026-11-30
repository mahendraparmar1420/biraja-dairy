import 'dart:convert';

import 'package:milk_basket/Constraint/shared_preference.dart';
import 'package:milk_basket/Constraint/shared_prefrence_constraint.dart';

import '../main.dart';

getCartId() {
  List<String> cartId = SharedPreference.localStorage
          .getStringList(SharedPreferenceConstraint.addCartValue) ??
      [];
  if (cartId != "null") {
    Map<String, dynamic> addCartValue = json.decode(cartId.last);
    String productId = addCartValue['id'];
    print('product ID  =======>>>>>>> $productId');
    return productId;
  }
  return "0";
}

getProductCount() {
  String cartId = SharedPreference.localStorage
      .getString(SharedPreferenceConstraint.addCartValue)
      .toString();
  if (cartId != "null") {
    Map<String, dynamic> addCartValue = json.decode(cartId);
    String productId = addCartValue['productUnit'];
    print('product unit =======>>>>>>> $productId');
    return productId;
  }
  return "";
}

getRole() {
  String role = SharedPreference.localStorage
              .getString(SharedPreferenceConstraint.userRole) ==
          null
      ? ""
      : SharedPreference.localStorage
          .getString(SharedPreferenceConstraint.userRole)
          .toString();
  return role;
}


getUserToken() {
  String token =
  SharedPreference.localStorage.getString(SharedPrefConstraint.token) == null
      ? ""
      : SharedPreference.localStorage
      .getString(SharedPrefConstraint.token)
      .toString();
  return token;
}
