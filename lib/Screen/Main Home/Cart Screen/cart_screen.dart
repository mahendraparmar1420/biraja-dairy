import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Cart%20Screen/Model/cart_view_model.dart';
import 'package:milk_basket/Utils/globalButton.dart';
import 'package:provider/provider.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Database/DBHelper.dart';
import '../../../Utils/add_product_cart_view.dart';
import '../../../Utils/buid_row_name&price.dart';
import '../../../new_model/cart_model_provider.dart';
import '../Home Screen/home_screen.dart';

class CartScreen extends StatefulWidget {
  final VoidCallback onNext;
  final List<String>? carts;

  const CartScreen({Key? key, this.carts, required this.onNext}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late CartViewModel _cartViewModel;
  double subPrice = 0.0;
  int amount = 0;
  String? name ;
  String? imagepath;
  int? totalamount = 0;
  @override
  void initState() {
    // TODO: implement initState
    carts.cartmodel = carts.items.values.toList();
    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
    // List<String> hh = [];
    // print(hh[5]);
    DBHelper().database;

    // SharedPreference.localStorage.setString("farmerid", "");

    _cartViewModel = Provider.of<CartViewModel>(context, listen: false);
    _cartViewModel.getData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    // subPriceTotal();
    Size size = MediaQuery.of(context).size;
    return
      Scaffold(
        // bottomNavigationBar: CustomBottomNaveMenu(index: 1),
        body: Column(
          children: [
            AppBar(
              elevation: 0,
              backgroundColor: Colors.transparent,
              title: Text(StringConstraint.cartDetails,
                  style: GlobalFontStyle.appBarFontStyle(context)),
              centerTitle: true,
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
            SizedBox(
              height: size.height * 0.009,
            ),
            carts.items.isNotEmpty ?
            Container(
              height: size.height * 0.06,
              child: Padding(
                padding:EdgeInsets.symmetric(vertical : size.height * 0.0,horizontal: size.width*0.15 ),
                child: GlobalButton(
                  onTap: widget.onNext,
                  //     () {
                  //   AppUtils.nextScreen(context,const CartCheckOutScreen());
                  // },
                  buttonName: StringConstraint.checkOut,
                  // height: size.height * 0.07,
                  width: size.width * 0.9,
                  borderWidth: size.height * 0.002,
                  fontSize: size.height * 0.1,
                  color: ColorConstraint.appSecondaryColor,
                  textColor: ColorConstraint.appPrimaryColor,
                  borderColor: ColorConstraint.appPrimaryColor,
                ),
              ),
            ) :
            SizedBox(
              height: size.height * 0.009,
            ),
          ],
        ),

      );
  }

  mainWidget(Size size) {
    return Expanded(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: size.height * 0.008,top: size.height*0.01),
              ),
              ListView.builder(
                itemCount: carts.items.values.length,
                shrinkWrap: true,
                padding: EdgeInsets.only(top: size.height*0.01),
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, menuindex) {
                  carts.cartmodel =
                      carts.items.values.toList();

                  var pricesplit = carts
                      .cartmodel[menuindex].price
                      .toString();
                  var spilit =
                      pricesplit.split('.').first;
                  var splitPrice = int.parse(spilit);
                  amount = splitPrice *
                      carts.cartmodel[menuindex].quantity!
                          .toInt();
                  var name = carts.cartmodel[menuindex].name.toString();
                  var imagepath = carts.cartmodel[menuindex].imagepath.toString();
                  var productQty = carts.cartmodel[menuindex].productQty.toString();
                  var unit = carts.cartmodel[menuindex].unit.toString();
                  return  AddProductCartView(
                    img: imagepath.toString(),
                    productName: name.toString(),
                    productDesc: "${productQty.toString()} ${unit.toString()}",
                    productPrice: '${StringConstraint.rs} ${carts.cartmodel[menuindex].price.toString()}/-',
                    appwidget:  Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceEvenly,
                      children: [
                        InkWell(
                            onTap: () {
                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                              setState(() {
                                carts
                                    .items
                                    .values
                                    .length;
                                if (carts.items.length ==
                                    1 &&
                                    carts.cartmodel[menuindex].quantity ==
                                        1) {
                                  setState(() {

                                  });

                                  carts.removeItem(carts
                                      .cartmodel[
                                  menuindex]
                                      .menuname
                                      .toString());
                                } else {
                                  carts.removeSingleItem(carts
                                      .cartmodel[
                                  menuindex]
                                      .menuname
                                      .toString());
                                  Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                }
                              });
                            },
                            child: Icon(
                              Icons.remove,
                              color: Colors
                                  .green,
                              size:
                              size.width *
                                  0.05,
                            )),
                        Text(
                          carts
                              .cartmodel[
                          menuindex]
                              .quantity
                              .toString(),
                          style: TextStyle(
                              color: Colors
                                  .green,
                              fontSize:
                              size.width *
                                  0.045,
                              fontWeight:
                              FontWeight
                                  .bold),
                        ),
                        InkWell(
                            onTap: () {
                              setState(() {
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                carts
                                    .addItem(
                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .menuname
                                        .toString(),
                                    int.parse(
                                        spilit),

                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .id
                                        .toString(),
                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .itemid
                                        .toString(),
                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .name
                                        .toString(),
                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .imagepath
                                        .toString(),
                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .productQty
                                        .toString(),
                                    carts
                                        .cartmodel[
                                    menuindex]
                                        .unit
                                        .toString(),
                                    carts.cartmodel[menuindex].farmerId.toString()


                                );
                              });
                            },
                            child: Icon(
                              Icons.add,
                              color: Colors
                                  .green,
                              size:
                              size.width *
                                  0.05,
                            )),
                      ],
                    ),

                    addItem: () {
                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                      setState(() {

                      });
                    },
                  );
                },
              ),
              const Divider(color: ColorConstraint.appDivider),
              Card(
                margin: EdgeInsets.all(size.height * 0.01),
                elevation: 3.0,
                child: Column(
                  children: [
                    RowBuild(name: "Total", price: "${carts.totalAmount}".toString()),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
