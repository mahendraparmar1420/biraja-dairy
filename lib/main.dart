import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:milk_basket/Constraint/shared_preference.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/order_request_screen.dart';
import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Screen/Login/login_screen.dart';
import 'Screen/Main Home/Cart Screen/Model/cart_view_model.dart';
import 'Utils/bottombar_screen.dart';
import 'Utils/farmer_bottombar_screen.dart';
import 'new_model/cart_model_provider.dart';

final GlobalKey<NavigatorState> navigatorKey =
GlobalKey(debugLabel: "Main Navigator");






void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreference.init();
  // SharedPreference.localStorage.setString(SharedPreferenceConstraint.token,"");
  Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) =>CartViewModel(),

        ),
        ChangeNotifierProvider(create: (_) => StringChanges())
      ],
      child: const MyApp(),
      // );
      // },
    ),
  );
}



class SharedPreference {
  static late SharedPreferences localStorage;
  // static late SharedPreference isUser;

  static Future init() async {
    localStorage = await SharedPreferences.getInstance();

    ///Set device Potration
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  }
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Biraja Dairy',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home:
        SharedPreference.localStorage.getString(SharedPreferenceConstraint.token) == "" || SharedPreference.localStorage.getString(SharedPreferenceConstraint.token) ==
            null
            ?  LoginScreen(userRole: StringConstraint.user)
            :       SharedPreference.localStorage.getString(SharedPreferenceConstraint.userRole) == StringConstraint.user ?
        BottomBarWidget() :
        BottomBarFarmerWidget()
      // BottomBarFarmerWidget(index: 0,)

    );
  }
}
