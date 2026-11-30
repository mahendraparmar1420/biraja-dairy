///File name : farmer_bottombar_screen.dart
///Developer: Parmar Mahendra
///Date: 7th June 2023
///Purpose : Bottom Bar view
import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/add_Product.dart';

import '../Screen/Farmer Screen/Home Screen/farmer_see_all_product.dart';
import '../Screen/Farmer Screen/Menu Screen/farmer_menu_screen.dart';
import '../Screen/Farmer Screen/Order Screen/order_request_screen.dart';
import '../Screen/Farmer Screen/Profile Screen/farmer_profile_screen.dart';


class BottomBarFarmerWidget extends StatefulWidget {
  final int? index;

   const BottomBarFarmerWidget({super.key, this.index});



  @override
  State<BottomBarFarmerWidget> createState() => _BottomBarFarmerWidgetState();
}






class _BottomBarFarmerWidgetState extends State<BottomBarFarmerWidget> {
  int selectedIndex = 0;

  List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>()
  ];


  void initState() {
    super.initState();

    selectedIndex = widget.index ?? 0;
  }


  // @override
  // void initState() {
  //   super.initState();
  //   Provider.of<StringChanges>(context, listen: false).changeString(
  //       carts.items.length.toString());
  //   selectedIndex = widget.index ?? 0;
  // }

  Widget build(BuildContext context) {
    return

      WillPopScope(
        // onWillPop: () async{
        //   AppUtils.nextScreenBackRemove(context, BottomBarWidget(index: 1,));
        //   return true;
        // },
        onWillPop: () async {
          final navigatorState = _navigatorKeys[selectedIndex].currentState;
          if (navigatorState != null) {
            final isFirstRouteInCurrentTab = !await navigatorState.maybePop();
            print('isFirstRouteInCurrentTab: ' + isFirstRouteInCurrentTab.toString());
            // Let the system handle the back button if we're on the first route
            return isFirstRouteInCurrentTab;
          } else {
            // Handle the case when currentState is null (if there's no associated navigator)
            return true; // You can change this behavior as needed
          }
        },

        child: Scaffold(
          backgroundColor: Colors.white,
          bottomNavigationBar:
          BottomNavigationBar(
            currentIndex: selectedIndex,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.home,
                  color: Colors.black45,
                ),
                label: "Home",
                // title: Text('HOME'),
                activeIcon: Icon(
                  Icons.home,
                  color: Colors.green,
                ),
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.add,
                  color: Colors.black45,
                ),
                label: "AddProduct",
                // title: Text('PROFILE'),
                activeIcon: Icon(
                  Icons.add,
                  color: Colors.green,
                ),
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.list,
                  color: Colors.black45,
                ),
                label: "Menu",
                // title: Text('PROFILE'),
                activeIcon: Icon(
                  Icons.list,
                  color: Colors.green,
                ),
              ),

              BottomNavigationBarItem(
                icon: Icon(
                  Icons.menu,
                  color: Colors.black45,
                ),
                label: "Menu",
                // title: Text('PROFILE'),
                activeIcon: Icon(
                  Icons.menu,
                  color: Colors.green,
                ),
              ),

            ],
            onTap: (index) {
              if (selectedIndex != index) {
                setState(() {
                  selectedIndex = index;
                  print(selectedIndex);
                });
              }
            },
          ),
          body: Stack(
            children: [
              _buildOffstageNavigator(0),
              _buildOffstageNavigator(1),
              _buildOffstageNavigator(2),
              _buildOffstageNavigator(3),
            ],
          ),
        ),
      );
  }

  void _next() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => const ProfileFarmerScreen()));
  }
  // void _menu() {
  //   Navigator.push(
  //       context, MaterialPageRoute(builder: (context) => FarmerSeeAllProduct()));
  // }
  // void _mnu() {
  //   Navigator.push(
  //       context, MaterialPageRoute(builder: (context) => OrderHistoryScreen()));
  // }



  Map<String, WidgetBuilder> _routeBuilders(BuildContext context, int index) {
    return {
      '/': (context) {
        return [
          OrderRequestScreen(),
          AddProduct(
            // onNext: _next,
          ),
          FarmerSeeAllProduct(
            // onMenu: _menu,
            // onhistory: _mnu,

          ),
          MenuFarmerScreen(
            onNext: _next,

          ),
        ].elementAt(index);
      },
    };
  }

  Widget _buildOffstageNavigator(int index) {
    var routeBuilders = _routeBuilders(context, index);

    return Offstage(
      offstage: selectedIndex != index,
      child: Navigator(
        key: _navigatorKeys[index],
        onGenerateRoute: (routeSettings) {
          return MaterialPageRoute(
            builder: (context) => routeBuilders[routeSettings.name]!(context),
          );
        },
      ),
    );
  }
}