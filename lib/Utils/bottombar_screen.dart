///File name : bottombar_screen.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : Bottom Bar view



import 'package:flutter/material.dart';
import 'package:milk_basket/Screen/Main%20Home/Cart%20Screen/cart_screen.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/product_details_screen.dart';
import 'package:provider/provider.dart';
import '../Screen/Farmer Screen/Menu Screen/show_all_address_menu.dart';
import '../Screen/Main Home/Cart Screen/cart_check_out.dart';
import '../Screen/Main Home/Menu Screen/order_history/order_history.dart';
import '../Screen/Main%20Home/Home%20Screen/home_screen.dart';
import '../Screen/Main%20Home/Menu%20Screen/menu_screen.dart';
import '../Screen/edit_profile/edit_profile.dart';
import '../new_model/cart_model_provider.dart';
import 'app_utils.dart';



class BottomBarWidget extends StatefulWidget {
  final int? index;

  BottomBarWidget({super.key,
    this.index
  });

  @override
  State<BottomBarWidget> createState() => _BottomBarWidgetState();
}

class _BottomBarWidgetState extends State<BottomBarWidget> {
  int selectedIndex = 0;

  List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>()
  ];

  @override
  void initState() {
    Provider.of<StringChanges>(context, listen: false).changeString(
        carts.items.length.toString());
    carts.cartmodel = carts.items.values.toList();

    super.initState();

    selectedIndex = widget.index ?? 0;
  }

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
            return true;
            // You can change this behavior as needed
          }
        },

        child: Scaffold(
          backgroundColor: Colors.white,
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: selectedIndex,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.home,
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
                  Icons.shopping_cart,
                ),
                label: "Shoppingcart",
                // title: Text('PROFILE'),
                activeIcon: Icon(
                  Icons.shopping_cart,
                  color: Colors.green,
                ),
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.menu,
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
            ],
          ),
        ),
      );
  }

  void _next() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => CartCheckOutScreen()));
  }
  void _menu() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => EditProfileScreen()));
  }
  void mnu() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) =>  ShowAllAddressMenu()));
  }





  Map<String, WidgetBuilder> _routeBuilders(BuildContext context, int index) {
    return {
      '/': (context) {
        return [
          HomeScreen(),
          CartScreen(
            onNext: _next,
          ),
          MenuScreen(
            onMenu: _menu,
            mn: mnu,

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