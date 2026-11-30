import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Screen/Farmer Screen/Home Screen/farmer_see_all_product.dart';
import '../Screen/Farmer Screen/Menu Screen/farmer_menu_screen.dart';
import '../Screen/Farmer Screen/Order Screen/order_request_screen.dart';
import '../Screen/Main Home/Cart Screen/cart_screen.dart';
import '../Screen/Main Home/Home Screen/home_screen.dart';
import '../Screen/Main Home/Menu Screen/Product/add_Product.dart';
import '../Screen/Main Home/Menu Screen/menu_screen.dart';
import 'app_utils.dart';
import 'debouncer.dart';

class CustomFarmerBottomNaveMenu extends StatefulWidget {
  final int? index;
  const CustomFarmerBottomNaveMenu({super.key,this.index});

  @override
  State<CustomFarmerBottomNaveMenu> createState() => _CustomFarmerBottomNaveMenuState();
}

class _CustomFarmerBottomNaveMenuState extends State<CustomFarmerBottomNaveMenu> {
  var currentIndex = 0;
  final Debouncer searchDebouncer = Debouncer(milliseconds:300);

  @override
  void initState() {
    if(widget.index!=null){
      currentIndex = widget.index!;
    }
  }

  @override
  Widget build(BuildContext context) {
   /* return BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              backgroundColor: Colors.green,
              label: "Home"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.search),
              backgroundColor: Colors.yellow,
              label: "Home"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              backgroundColor: Colors.blue,
              label: "Home"
          ),
        ],
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Colors.black,
        iconSize: 40,
        elevation: 5
    );*/

    return CustomNavigationBar(
      // elevation: 0.0,
      iconSize: 30.0,
      selectedColor: ColorConstraint.appSecondaryColor,
      strokeColor: Colors.transparent,
      unSelectedColor: ColorConstraint.appBgCard,
      backgroundColor: Colors.white,

      items: [
        CustomNavigationBarItem(
          icon: const Icon(Icons.home),
        ),
        CustomNavigationBarItem(
          icon:const Icon(Icons.add),
        ),
        CustomNavigationBarItem(
          icon:const Icon(Icons.list),
        ),
        CustomNavigationBarItem(
          icon:const Icon(Icons.menu),
        ),
      ],
      currentIndex: currentIndex,

      onTap: (index) {
        searchDebouncer.run((){
          if(index==0){
            AppUtils.nextScreen(context, OrderRequestScreen());
          }else if(index==1){
            AppUtils.nextScreen(context, AddProduct());
          }else if (index==2){
            AppUtils.nextScreen(context, FarmerSeeAllProduct());
          }else{
            AppUtils.nextScreen(context, MenuFarmerScreen(onNext: () {

            },));
          }
        });




      },
    );
  }
}
