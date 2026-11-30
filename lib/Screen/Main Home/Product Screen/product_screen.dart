import 'package:flutter/material.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/product_details_screen.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/bottombar_screen.dart';
import 'package:provider/provider.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/font_style_fix.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/product_view.dart';
import '../../../main.dart';
import '../../../new_model/cart_model_provider.dart';
import '../Home Screen/home_screen.dart';
import 'ProductlistApi/viewProductList_bloc.dart';
import 'ProductlistApi/viewProductList_response.dart';
import 'ProductlistApi/viewProductList_state.dart';





class ProductScreen extends StatefulWidget {
  final int? productId;
  final int? index;

  const ProductScreen({Key? key, this.productId, this.index}) : super(key: key);

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  ViewProductListBloc productListBloc = ViewProductListBloc();
  List<ViewProductData> productData = [];
  int index = 0;

  listenForViewProductList() {
    productListBloc.viewProductListState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          productData = value.data!.data!;
        } else {}
      }
      if (value.isError()) {
        // AppUtils.instance.popScreen(context);
        StringConstraint.somethingWrong2.showToast(context);
      }
    });
  }

  getData({
    required String masterProductId,
    // required String productId,
  }) {
    listenForViewProductList();
    productListBloc.viewProductListDS(
      //  screenName: "ProductPage",
      masterProductId: masterProductId,
      // productId: productId
    );
  }

  // late CartViewModel _cartViewModel;

  bool viewChanges = true;

  @override
  void initState() {
    // TODO: implement initState
    // DBHelper().database;
    // _cartViewModel = Provider.of<CartViewModel>(context, listen: false);
    // _cartViewModel.getData();
    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

    getData(masterProductId: widget.productId.toString());

    super.initState();
  }

  /// Stream Builder
  Widget _viewProductList(Size size) => StreamBuilder<ViewProductListState>(
      stream: productListBloc.viewProductListState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Scaffold(body: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(context, size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(context, size);
        }
        return mainWidget(context, size);
      });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return _viewProductList(size);
  }

  Future<bool> onWillPop() {
    Navigator.of(context, rootNavigator: true)
        .pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (BuildContext context) {
          return  BottomBarWidget();
        },
      ),
          (_) => false, );
    return Future.value(true);
  }


  mainWidget(BuildContext context, Size size) {
    return  WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: InkWell(
              onTap: () {
                // AppUtils.nextScreenBackRemove(context, BottomBarWidget(index: 0,));
                onWillPop();

              },
              child: Icon(
                Icons.arrow_back,
                color: ColorConstraint.appSecondaryColor,
                size: size.height * 0.04,
              )),
          title: Text(
            "Products",
            style: GlobalFontStyle.appBarFontStyle(context),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.01),
              child: InkWell(
                onTap: () {
                  setState(() {
                    viewChanges = viewChanges ? false : true;
                  });
                },
                child: Icon(
                  viewChanges ? Icons.grid_view_rounded : Icons.list,
                  color: ColorConstraint.appSecondaryColor,
                  size: size.width * 0.08,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: size.width * 0.03),
                      child: productData.isNotEmpty
                          ? Text(productData[1].productCategory!.name.toString(),style: GlobalFontStyle.productTitleFontStyle(context),)
                          : Text('No data available',style: GlobalFontStyle.productTitleFontStyle(context),)
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.01,
                          horizontal: size.width * 0.03),
                      child: viewChanges
                          ?
                      ListView.builder(
                        itemCount: productData.length,
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          return
                            Column(
                              children: [
                                SizedBox(height: size.height * 0.015,),
                                ProductListView(
                                  size: size,
                                  image: productData[index]
                                      .productCategory!
                                      .imageNameUrl
                                      .toString(),

                                  productName: productData[index].name.toString(),
                                  productQuantity: "${productData[index].quantity.toString()} ${productData[index].unit.toString()}"
                                  ,
                                  productPrice: '${StringConstraint.rs} ${productData[index].amount.toString()}/-',
                                  openPageDetails: () {
                                    AppUtils.nextScreen(
                                        context,
                                        ProductDetailsScreen(
                                          farmerId: productData[index]
                                              .farmerInformation!
                                              .id
                                              .toString(),
                                          productId:
                                          productData[index].id.toString(),
                                          masterCategoryId: productData[index]
                                              .productCategory!
                                              .id
                                              .toString(),
                                        ));
                                  },

                                  addWidget: carts.itemsdata.containsKey(
                                      productData[index].id?.toString() ?? '')
                                      ?
                                  Card(
                                    elevation: 2,
                                    child: SizedBox(
                                      // color: Colors.yellow,
                                      height: size.height * 0.045,
                                      width: size.width * 0.9,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                        children: [
                                          InkWell(
                                            onTap: () {

                                              setState(() {
                                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                                final productId = productData[index].id?.toString() ?? '';
                                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                                final cartItem =
                                                carts.items[productId];
                                                if (cartItem != null && cartItem.quantity == 1) {
                                                  carts.removeSingleItem(productId);
                                                  setState(() {
                                                    productData[index].isAdded = false;                                                // carts.itemsdata.clear();
                                                    print("print---------->${carts.itemsdata.isEmpty}");
                                                    // SharedPreference.localStorage.setString(
                                                    //   "farmerid", "",
                                                    // );
                                                    print("shared farmerid2222 -------------------------${SharedPreference.localStorage.getString("farmerid")}");

                                                    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                                  });
                                                } else if (cartItem != null) {
                                                  carts.removeSingleItem(productId);
                                                  Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                                }
                                              });
                                              if(carts.items.isEmpty){
                                                SharedPreference.localStorage.setString(
                                                  "farmerid", "",
                                                );
                                              }

                                            },
                                            child: const Icon(
                                              Icons.remove,
                                              color: Colors.green,
                                            ),
                                          ),
                                          Text(
                                            (carts
                                                .items[productData[
                                            index]
                                                .id
                                                ?.toString()]
                                                ?.quantity ??
                                                0)
                                                .toString(),
                                            style: const TextStyle(
                                                color: Colors.black),
                                          ),

                                          InkWell(
                                            child: const Icon(Icons.add,
                                                color: Colors.green),
                                            onTap: () {
                                              print("-------------------------------------maini");
                                              setState(() {
                                                final productId = productData[index].id?.toString() ?? '';

                                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                                print("================${carts.itemsdata.length.toString()}");

                                                carts.addItem(
                                                  productId,
                                                  int.parse(productData[
                                                  index]
                                                      .amount
                                                      ?.toString() ??
                                                      '0'),
                                                  productData[index]
                                                      .id
                                                      ?.toString() ??
                                                      '',
                                                  productId,
                                                  productData[index]
                                                      .name
                                                      ?.toString() ??
                                                      '',
                                                  productData[index]
                                                      .productCategory
                                                      ?.imageNameUrl
                                                      .toString() ??
                                                      '',
                                                  productData[index]
                                                      .quantity
                                                      ?.toString() ??
                                                      '',
                                                  productData[index]
                                                      .unit
                                                      ?.toString() ??
                                                      '',
                                                  productData[index].farmerInformation?.id.toString() ?? '',

                                                );
                                              });
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                      :
                                  InkWell(
                                    onTap: ()
                                    {
                                      // // Check if the cart is empty
                                      // // String? a = SharedPreference.localStorage.getString("farmerid");
                                      //
                                      // print("aaaaaaaaaaaaaaaaaaaaaaa--------------->${SharedPreference.localStorage.getString("farmerid")}");
                                      // print("9999999999------------->${productCategoryList[index].products![subIndex].farmerInformation!.id.toString()}");

                                      if((SharedPreference.localStorage.getString("farmerid")??"").isEmpty){
                                        SharedPreference.localStorage.setString(
                                          "farmerid",productData[index].farmerInformation!.id.toString(),
                                        );


                                        setState(() {});
                                        // If the new product belongs to the same farmer, simply add it to the cart
                                        final productId = productData[index].id?.toString() ?? '';

                                        Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                        carts.addItem(
                                          productId,
                                          int.parse(productData[
                                          index]
                                              .amount
                                              ?.toString() ??
                                              '0'),
                                          productData[index]
                                              .id
                                              ?.toString() ??
                                              '',
                                          productId,
                                          productData[index]
                                              .name
                                              ?.toString() ??
                                              '',
                                          productData[index]
                                              .productCategory
                                              ?.imageNameUrl
                                              .toString() ??
                                              '',
                                          productData[index]
                                              .quantity
                                              ?.toString() ??
                                              '',
                                          productData[index]
                                              .unit
                                              ?.toString() ??
                                              '',
                                          productData[index].farmerInformation?.id.toString() ?? '',

                                        );



                                        // Update the state to reflect the product was added to the cart
                                        setState(() {
                                          productData[index].isAdded = true;
                                          Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                        });

                                      }
                                      else if((SharedPreference.localStorage.getString("farmerid")??"")==productData[index].farmerInformation!.id.toString()){

                                        setState(() {});
                                        // If the new product belongs to the same farmer, simply add it to the cart
                                        final productId = productData[index].id?.toString() ?? '';

                                        Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                        carts.addItem(
                                          productId,
                                          int.parse(productData[
                                          index]
                                              .amount
                                              ?.toString() ??
                                              '0'),
                                          productData[index]
                                              .id
                                              ?.toString() ??
                                              '',
                                          productId,
                                          productData[index]
                                              .name
                                              ?.toString() ??
                                              '',
                                          productData[index]
                                              .productCategory
                                              ?.imageNameUrl
                                              .toString() ??
                                              '',
                                          productData[index]
                                              .quantity
                                              ?.toString() ??
                                              '',
                                          productData[index]
                                              .unit
                                              ?.toString() ??
                                              '',
                                          productData[index].farmerInformation?.id.toString() ?? '',

                                        );


                                        // Update the state to reflect the product was added to the cart
                                        setState(() {
                                          productData[index].isAdded = true;
                                          Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                        });
                                      }
                                      else {
                                        Builder(index: index);
                                      }

                                    },
                                    child: Card(
                                      color: ColorConstraint.appSecondaryColor,
                                      elevation: 3,
                                      child: SizedBox(
                                        height: size.height * 0.05,
                                        width: size.width,
                                        child: Center(
                                          child: Text(
                                            "Add to cart",
                                            style: TextStyle(
                                              color: ColorConstraint.appPrimaryColor,
                                              fontSize: size.width * 0.04,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), farmaerName: productData[index]
                                    .farmerInformation!
                                    .name
                                    .toString()

                                ),
                              ],
                            );


                        },

                      )
                          : GridView.builder(
                        itemCount: productData.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.only(top: size.height * 0.01),
                        physics: const BouncingScrollPhysics(),
                        gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio:
                          size.width / (size.height / 1.27),
                          crossAxisSpacing: size.width * 0.01,
                          mainAxisSpacing: size.height * 0.01,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.01,
                                horizontal: size.width * 0.02),
                            child: ProductView(
                              openPageDetails: () {
                                AppUtils.nextScreen(
                                    context,
                                    ProductDetailsScreen(
                                      farmerId: productData[index]
                                          .farmerInformation!
                                          .id
                                          .toString(),
                                      productId:
                                      productData[index].id.toString(),
                                      masterCategoryId: productData[index]
                                          .productCategory!
                                          .id
                                          .toString(),
                                    ));
                              },
                              addWidget: carts.itemsdata.containsKey(
                                  productData[index].id?.toString() ??
                                      '')
                                  ?
                              Card(
                                elevation: 2,
                                child: SizedBox(
                                  // color: Colors.yellow,
                                  height: size.height * 0.045,
                                  width: size.width * 0.9,
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                    children: [
                                      InkWell(
                                        onTap: () {

                                          setState(() {
                                            Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                            final productId = productData[index].id?.toString() ?? '';
                                            Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                            final cartItem =
                                            carts.items[productId];
                                            if (cartItem != null && cartItem.quantity == 1) {
                                              carts.removeSingleItem(productId);
                                              setState(() {
                                                productData[index].isAdded = false;                                                // carts.itemsdata.clear();
                                                print("print---------->${carts.itemsdata.isEmpty}");
                                                // SharedPreference.localStorage.setString(
                                                //   "farmerid", "",
                                                // );
                                                print("shared farmerid2222 -------------------------${SharedPreference.localStorage.getString("farmerid")}");

                                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                              });
                                            } else if (cartItem != null) {
                                              carts.removeSingleItem(productId);
                                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                            }
                                          });
                                          if(carts.items.isEmpty){
                                            SharedPreference.localStorage.setString(
                                              "farmerid", "",
                                            );
                                          }

                                        },
                                        child: const Icon(
                                          Icons.remove,
                                          color: Colors.green,
                                        ),
                                      ),
                                     Text(
                                        (carts
                                            .items[productData[
                                        index]
                                            .id
                                            ?.toString()]
                                            ?.quantity ??
                                            0)
                                            .toString(),
                                        style: const TextStyle(
                                            color: Colors.black),
                                      ),

                                      InkWell(
                                        child: const Icon(Icons.add,
                                            color: Colors.green),
                                        onTap: () {
                                          print("-------------------------------------maini");
                                          setState(() {
                                            final productId = productData[index].id?.toString() ?? '';

                                            Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                            print("================${carts.itemsdata.length.toString()}");

                                            carts.addItem(
                                              productId,
                                              int.parse(productData[
                                              index]
                                                  .amount
                                                  ?.toString() ??
                                                  '0'),
                                              productData[index]
                                                  .id
                                                  ?.toString() ??
                                                  '',
                                              productId,
                                              productData[index]
                                                  .name
                                                  ?.toString() ??
                                                  '',
                                              productData[index]
                                                  .productCategory
                                                  ?.imageNameUrl
                                                  .toString() ??
                                                  '',
                                              productData[index]
                                                  .quantity
                                                  ?.toString() ??
                                                  '',
                                              productData[index]
                                                  .unit
                                                  ?.toString() ??
                                                  '',
                                              productData[index].farmerInformation?.id.toString() ?? '',

                                            );
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              )
                                  :
                              InkWell(
                                onTap: ()
                                {
                                  // // Check if the cart is empty
                                  // // String? a = SharedPreference.localStorage.getString("farmerid");
                                  //
                                  // print("aaaaaaaaaaaaaaaaaaaaaaa--------------->${SharedPreference.localStorage.getString("farmerid")}");
                                  // print("9999999999------------->${productCategoryList[index].products![subIndex].farmerInformation!.id.toString()}");

                                  if((SharedPreference.localStorage.getString("farmerid")??"").isEmpty){
                                    SharedPreference.localStorage.setString(
                                      "farmerid",productData[index].farmerInformation!.id.toString(),
                                    );


                                    setState(() {});
                                    // If the new product belongs to the same farmer, simply add it to the cart
                                    final productId = productData[index].id?.toString() ?? '';

                                    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    carts.addItem(
                                      productId,
                                      int.parse(productData[
                                      index]
                                          .amount
                                          ?.toString() ??
                                          '0'),
                                      productData[index]
                                          .id
                                          ?.toString() ??
                                          '',
                                      productId,
                                      productData[index]
                                          .name
                                          ?.toString() ??
                                          '',
                                      productData[index]
                                          .productCategory
                                          ?.imageNameUrl
                                          .toString() ??
                                          '',
                                      productData[index]
                                          .quantity
                                          ?.toString() ??
                                          '',
                                      productData[index]
                                          .unit
                                          ?.toString() ??
                                          '',
                                      productData[index].farmerInformation?.id.toString() ?? '',

                                    );



                                    // Update the state to reflect the product was added to the cart
                                    setState(() {
                                      productData[index].isAdded = true;
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    });

                                  }
                                  else if((SharedPreference.localStorage.getString("farmerid")??"")==productData[index].farmerInformation!.id.toString()){

                                    setState(() {});
                                    // If the new product belongs to the same farmer, simply add it to the cart
                                    final productId = productData[index].id?.toString() ?? '';

                                    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    carts.addItem(
                                      productId,
                                      int.parse(productData[
                                      index]
                                          .amount
                                          ?.toString() ??
                                          '0'),
                                      productData[index]
                                          .id
                                          ?.toString() ??
                                          '',
                                      productId,
                                      productData[index]
                                          .name
                                          ?.toString() ??
                                          '',
                                      productData[index]
                                          .productCategory
                                          ?.imageNameUrl
                                          .toString() ??
                                          '',
                                      productData[index]
                                          .quantity
                                          ?.toString() ??
                                          '',
                                      productData[index]
                                          .unit
                                          ?.toString() ??
                                          '',
                                      productData[index].farmerInformation?.id.toString() ?? '',

                                    );


                                    // Update the state to reflect the product was added to the cart
                                    setState(() {
                                      productData[index].isAdded = true;
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    });
                                  }
                                  else {
                                    Builder(index: index);
                                  }

                                },
                                child: Card(
                                  color: ColorConstraint.appSecondaryColor,
                                  elevation: 3,
                                  child: SizedBox(
                                    height: size.height * 0.05,
                                    width: size.width,
                                    child: Center(
                                      child: Text(
                                        "Add to cart",
                                        style: TextStyle(
                                          color: ColorConstraint.appPrimaryColor,
                                          fontSize: size.width * 0.04,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              image: productData[index]
                                  .productCategory!
                                  .imageNameUrl
                                  .toString(),
                              productName:
                              productData[index].name.toString(),
                              productQuantity:
                              "${productData[index].quantity.toString()} ${productData[index].unit.toString()}",
                              productPrice:
                              '${StringConstraint.rs}${productData[index].amount.toString()}/-',
                              farmerName: productData[index]
                                  .farmerInformation!
                                  .name
                                  .toString(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // bottomNavigationBar: CustomBottomNaveMenu(index: 0),

      ),
    );
  }
  Builder({index,subIndex}) {
    Size size = MediaQuery.of(context).size;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return
          AlertDialog(
            title: Center(child: Text("Alert")),
            contentPadding: EdgeInsets.all(15),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("You can only add products from one farmer at a time."),
              ],
            ),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {});
                      AppUtils.backScreen(context);
                    },
                    style: ElevatedButton.styleFrom(
                      primary: Colors.red, // Button color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20), // Rounded shape
                      ),
                      minimumSize: Size(85, 0), // Decrease button width
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      child: const Text("Cancel"),
                    ),
                  ),

                  SizedBox(width: size.width * 0.1),
                  ElevatedButton(
                    onPressed:  () {
                      print("-----------------a6");

                      // If the new product belongs to a different farmer, clear the cart and add the new product
                      final productId = productData[index].id?.toString() ?? '';
                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                      carts.itemsdata.clear();
                      carts.addItem(
                        productId,
                        int.parse(productData[
                        index]
                            .amount
                            ?.toString() ??
                            '0'),
                        productData[index]
                            .id
                            ?.toString() ??
                            '',
                        productId,
                        productData[index]
                            .name
                            ?.toString() ??
                            '',
                        productData[index]
                            .productCategory
                            ?.imageNameUrl
                            .toString() ??
                            '',
                        productData[index]
                            .quantity
                            ?.toString() ??
                            '',
                        productData[index]
                            .unit
                            ?.toString() ??
                            '',
                        productData[index].farmerInformation?.id.toString() ?? '',

                      );
                      // Save the farmer ID in SharedPreferences
                      SharedPreference.localStorage.setString(
                        "farmerid", productData[index].farmerInformation!.id.toString(),
                      );

                      // Update the state to reflect the product was added to the cart
                      productData[index].isAdded = true;
                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                      setState(() {
                        AppUtils.backScreen(context);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      primary: Colors.white, // Button color
                      onPrimary: Colors.black, // Text color
                      side: BorderSide(color: Colors.black), // Border color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20), // Rounded shape
                      ),
                      minimumSize: Size(85, 0), // Decrease button width
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      child: const Text("Ok"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.015),
            ],
          );
      },
    );
  }
}






class ProductListView extends StatelessWidget {
  const ProductListView(
      {Key? key,
        required this.size, required this.image,
        required this.productName,
        required this.productQuantity,
        required this.productPrice,
        this.removeItem,
        this.addItem,
        this.openPageDetails,
        this.onTap,

        this.addWidget, required this.farmaerName})
      : super(key: key);

  final Size size;
  final String image;
  final String productName;
  final String productQuantity;
  final String farmaerName;
  final String productPrice;
  final GestureTapCallback? removeItem;
  final GestureTapCallback? addItem;
  final GestureTapCallback? openPageDetails;
  final GestureTapCallback? onTap;
  final Widget? addWidget;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height * 0.24,
      child: InkWell(
        onTap: openPageDetails,
        child: Card(
          elevation: 2,
          margin: EdgeInsets.symmetric(
              vertical: size.height * 0.0, horizontal: size.width * 0.01),
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: size.height * 0.013, horizontal: size.width * 0.04),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(size.height * 0.02),
                  child: AspectRatio(
                    aspectRatio: size.width / (size.height / 2.2),
                    child: Image.network(
                      image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: size.width * 0.04),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: GlobalFontStyle.productTitleFontStyle(context),
                      ),
                      SizedBox(height: size.height * 0.009),
                      Text(
                        productQuantity,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style:
                        GlobalFontStyle.productQuantityFontStyle(context),
                      ),
                      SizedBox(height: size.height * 0.009),
                      Text(
                        productPrice,
                        style: GlobalFontStyle.productPriceFontStyle(context),
                      ),
                      SizedBox(height: size.height * 0.005),
                      Text(
                        farmaerName,
                        style: GlobalFontStyle.productPriceFontStyle(context),
                      ),
                      SizedBox(height: size.height * 0.005),

                      Container(
                        child: addWidget,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        ),

      ),
    );
  }
}
