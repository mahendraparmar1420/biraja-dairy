import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/add_Address.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/show_All_Address.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Payout_History/payment_qr_screen.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/product_screen.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/globalButton.dart';

import '../../../Utils/buid_row_name&price.dart';
import '../../../Utils/check_out_product_view.dart';
import '../Home Screen/home_screen.dart';

class CartCheckOutScreen extends StatefulWidget {
  const CartCheckOutScreen({Key? key}) : super(key: key);

  @override
  State<CartCheckOutScreen> createState() => _CartCheckOutScreenState();
}

class _CartCheckOutScreenState extends State<CartCheckOutScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return  WillPopScope(
        onWillPop: () async {
      AppUtils.backScreen(context);
      return false;
    },
      child: Scaffold(
        body: Column(
          children: [
            AppBarWidget(
              icon: Icons.arrow_back,
              appName: 'Order Summary',
              onTap: () => AppUtils.backScreen(context),
            ),
            carts.items.isEmpty
                ? SizedBox(

              height: size.height * 0.7,
              child: Center(
                child: Text("No Order!",
                  style: TextStyle(
                    fontSize: size.width * 0.07
                    ,color: ColorConstraint.appSecondaryColor,
                  ),
                ),
              ),
            ) :
            mainWidget(size),
          ],
        ),
        bottomNavigationBar: Container(
          //color: Colors.deepOrange,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical:size.height * 0.01,horizontal: size.width*0.04),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${StringConstraint.rs} ${carts.totalAmount.toString()}",
                  style: GoogleFonts.roboto(
                    color: ColorConstraint.appSecondaryColor,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w800,
                    fontSize: size.height * 0.025,
                  ),
                ),
                Container(
                  height: size.height * 0.06,
                  child: GlobalButton(
                    onTap: () {
                      AppUtils.nextScreen(context, ShowAllAddress());
                    },
                    buttonName: "Select Address",
                    // height: size.height * 0.055,
                    width: size.width * 0.43,
                    borderWidth: size.height * 0.002,
                    fontSize: size.height * 0.02,
                    color: ColorConstraint.appSecondaryColor,
                    textColor: ColorConstraint.appPrimaryColor,
                    borderColor: ColorConstraint.appPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Expanded mainWidget(Size size) {
    return Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  itemCount: carts.items.values.length,
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(top: size.height * 0.01),
                  itemBuilder: (context, index) {
                    return  CheckOutProductView(
                      img: carts.cartmodel[index].imagepath.toString(),
                      productTitle: carts.cartmodel[index].name.toString(),
                      productDesc: "${carts.cartmodel[index].productQty.toString()} ${carts.cartmodel[index].unit.toString()}",
                      productQty: carts.cartmodel[index].quantity.toString(),
                      productPrice: carts.cartmodel[index].price.toString(),
                    );
                  },
                ),
                Card(
                  margin: EdgeInsets.symmetric(vertical:size.height * 0.01,horizontal: size.width*0.03),
                  elevation: 3.0,
                  child: Column(
                    children: [
                       RowBuild(name: "Net Payment", price: carts.totalAmount.toString()),
                      // const Divider(color: ColorConstraint.appDivider),

                    ],
                  ),
                ),
              ],
            ),
          ),
        );
  }
}


