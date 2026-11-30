import 'dart:math';

import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'no_internet.dart';

Future<InternetConnectionStatus> statusChecker() async {

  var hasInternet = await InternetConnectionChecker().connectionStatus;

  return hasInternet;
}

void noInternetNavigator(BuildContext context){

  Navigator.push(context, MaterialPageRoute(builder: (context)=>const NoInternet()));

}


class BackendService {
  static Future<List<Map<String, String>>> getSuggestions(String query) async {
    await Future<void>.delayed(Duration(seconds: 1));

    return List.generate(3, (index) {
      return {
        'name': query + index.toString(),
        'price': Random().nextInt(100).toString()
      };
    });
  }
}
