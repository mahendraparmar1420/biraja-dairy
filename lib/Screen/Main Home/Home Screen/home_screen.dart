import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/Api/bloc/product_category_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/product_screen.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/main.dart';
import 'package:provider/provider.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Database/DBHelper.dart';
import '../../../Utils/app_bar_widget.dart';
import '../../../Utils/custom_loader.dart';
import 'package:milk_basket/Screen/Main%20Home/Cart%20Screen/Model/cart_view_model.dart';
import '../../../Utils/image_carousel.dart';
import '../../../Utils/product_view.dart';
import '../Product Screen/product_details_screen.dart';
import 'Api/entity/product_category_reponse.dart';
import 'Api/state/product_category_state.dart';
import '../../../new_model/cart_model_provider.dart';

Carts carts = Carts();

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late CartViewModel _cartViewModel;
  String? selectedFarmerId;
  ProductCategoryListBloc productCategoryListBloc = ProductCategoryListBloc();
  List<ProductCategoryData> productCategoryList = [];

  @override
  void initState() {
    carts.cartmodel = carts.items.values.toList();
    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
    // List<String> hh = [];
    // print(hh[5]);
    DBHelper().database;

    // SharedPreference.localStorage.setString("farmerid", "");
    print("shared farmerid -------------------------${SharedPreference.localStorage.getString("farmerid")}");
    getAll();
    _cartViewModel = Provider.of<CartViewModel>(context, listen: false);
    _cartViewModel.getData();
    super.initState();
  }

  getAll() {
    productCategoryListBloc.productCategoryView();
    productCategoryViewListener();
  }

  /// Product Category Listener
  productCategoryViewListener() {
    productCategoryListBloc.productListState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          productCategoryList = value.data!.data!;
          setState(() {});
        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }



  /// Stream Builder
  Widget _productCategoryMain(Size size) =>
      StreamBuilder<ProductCategoryListState>(
          stream: productCategoryListBloc.productListState,
          builder: (context, snapshot) {
            if (snapshot.data?.isLoading() ?? false) {
              return CustomLoader(size: size.width * 0.2);
            }
            if (snapshot.data?.isCompleted() ?? false) {
              return productCategoryMainWidget(size);
            }
            if (snapshot.data?.isError() ?? false) {
              return productCategoryMainWidget(size);
            }
            return productCategoryMainWidget(size);
          });



  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;
    return  Scaffold(
      body: Column(
        children: [
          const AppBarWidget(
            appName: "Biraja Dairy",
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const ImageCarousel(),

                  /// product Category
                  _productCategoryMain(size),
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: CustomBottomNaveMenu(index: 0),
    );
  }

  /// Main Widget
  productCategoryMainWidget(Size size) {
    return Padding(
      padding: EdgeInsets.only(bottom: size.height * 0.03),
      child:
      ListView.builder(
        physics: const PageScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: productCategoryList.length,
        itemBuilder: (context, index) {
          carts.items.values.length;

          return
            productCategoryList[index].products!.isEmpty ? SizedBox.shrink() :
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.022),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        productCategoryList[index].name.toString(),
                        style: GlobalFontStyle.productPriceFontStyle(context),
                      ),
                      InkWell(
                          onTap: () {
                            AppUtils.nextScreen(
                                context,
                                ProductScreen(
                                  productId: productCategoryList[index].id,
                                ));
                          },
                          child: Text('View All',
                              style:
                              GlobalFontStyle.productPriceFontStyle(context)))
                    ],
                  ),
                ),

                // SizedBox(height: size.height * 0.01),
                GridView.builder(
                  itemCount: productCategoryList[index].products!.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.only(
                      top: size.height * 0.01, bottom: size.height * 0.03),
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: size.width / (size.height / 1.27),
                    crossAxisSpacing: size.width * 0.01,
                    mainAxisSpacing: size.height * 0.01,
                  ),
                  itemBuilder: (BuildContext context, int subIndex) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.01,
                          horizontal: size.width * 0.01),
                      child: ProductView(
                        openPageDetails: () {
                          AppUtils.nextScreen(
                              context,
                              ProductDetailsScreen(
                                  farmerId: productCategoryList[index]
                                      .products![subIndex]
                                      .farmerInformation!
                                      .id
                                      .toString(),
                                  productId: productCategoryList[index]
                                      .products![subIndex]
                                      .id
                                      .toString(),
                                  masterCategoryId:
                                  productCategoryList[index].id.toString()
                              )
                          );
                        },
                        image: productCategoryList[index].image.toString(),
                        productName:
                        productCategoryList[index].products![subIndex].name.toString(),
                        productQuantity:
                        "${productCategoryList[index].products![subIndex].quantity.toString()} ${productCategoryList[index].products![subIndex].unit.toString()}",
                        productPrice:
                        '${StringConstraint.rs} ${productCategoryList[index].products![subIndex].amount.toString()}/-',
                        farmerName: productCategoryList[index].products![subIndex].farmerInformation!.name.toString(),

                        /// Increment and Decrement item




                        addWidget: carts.itemsdata.containsKey(
                            productCategoryList[index]
                                .products?[subIndex]
                                .id
                                ?.toString() ??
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
                                      final productId = productCategoryList[index].products?[subIndex].id?.toString() ?? '';
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                      final cartItem =
                                      carts.items[productId];
                                      if (cartItem != null && cartItem.quantity == 1) {
                                        carts.removeSingleItem(productId);
                                        setState(() {
                                          productCategoryList[index].isAdded = false;
                                          // carts.itemsdata.clear();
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
                                  (carts.items[productCategoryList[index].products?[subIndex].id?.toString()]?.quantity ?? "1").toString(),
                                  style: const TextStyle(color: Colors.black),
                                ),
                                InkWell(
                                  child: const Icon(Icons.add,
                                      color: Colors.green),
                                  onTap: () {
                                    print("-------------------------------------maini");
                                    setState(() {
                                      final productId =
                                          productCategoryList[index].products?[subIndex].id?.toString() ??'';
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                      print("================${carts.itemsdata.length.toString()}");

                                      carts.addItem(
                                        productId,
                                        int.parse(
                                          productCategoryList[index].products?[subIndex].amount?.toString() ?? '',
                                        ),
                                        productCategoryList[index].id?.toString() ?? '',
                                        productId,
                                        productCategoryList[index].products?[subIndex].name.toString() ?? '',
                                        productCategoryList[index].image.toString(),
                                        productCategoryList[index].products?[subIndex].quantity.toString() ?? '',
                                        productCategoryList[index].products?[subIndex].unit.toString() ?? '',
                                        productCategoryList[index].products?[subIndex].farmerInformation?.id.toString() ?? '',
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
                            // Check if the cart is empty
                            // String? a = SharedPreference.localStorage.getString("farmerid");

                            print("aaaaaaaaaaaaaaaaaaaaaaa--------------->${SharedPreference.localStorage.getString("farmerid")}");
                            print("9999999999------------->${productCategoryList[index].products![subIndex].farmerInformation!.id.toString()}");

                            if((SharedPreference.localStorage.getString("farmerid")??"").isEmpty){
                              SharedPreference.localStorage.setString(
                                "farmerid",productCategoryList[index].products![subIndex].farmerInformation!.id.toString(),
                              );


                              setState(() {});
                              // If the new product belongs to the same farmer, simply add it to the cart
                              final productId = productCategoryList[index]
                                  .products?[subIndex]
                                  .id
                                  ?.toString() ??
                                  '';
                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              carts.addItem(
                                productId,
                                int.parse(productCategoryList[index].products?[subIndex].amount?.toString() ?? '',),
                                productCategoryList[index].id?.toString() ?? '',
                                productId,
                                productCategoryList[index].products?[subIndex].name.toString() ?? '',
                                productCategoryList[index].image.toString(),
                                productCategoryList[index].products?[subIndex].quantity.toString() ?? '',
                                productCategoryList[index].products?[subIndex].unit.toString() ?? '',
                                productCategoryList[index].products?[subIndex].farmerInformation?.id.toString() ?? '',
                              );


                              // Update the state to reflect the product was added to the cart
                              setState(() {
                                productCategoryList[index].isAdded = true;
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              });

                            }
                            else if((SharedPreference.localStorage.getString("farmerid")??"")==productCategoryList[index].products![subIndex].farmerInformation!.id.toString()){

                              setState(() {});
                              // If the new product belongs to the same farmer, simply add it to the cart
                              final productId = productCategoryList[index]
                                  .products?[subIndex]
                                  .id
                                  ?.toString() ??
                                  '';
                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              carts.addItem(
                                productId,
                                int.parse(productCategoryList[index].products?[subIndex].amount?.toString() ?? '',),
                                productCategoryList[index].id?.toString() ?? '',
                                productId,
                                productCategoryList[index].products?[subIndex].name.toString() ?? '',
                                productCategoryList[index].image.toString(),
                                productCategoryList[index].products?[subIndex].quantity.toString() ?? '',
                                productCategoryList[index].products?[subIndex].unit.toString() ?? '',
                                productCategoryList[index].products?[subIndex].farmerInformation?.id.toString() ?? '',
                              );


                              // Update the state to reflect the product was added to the cart
                              setState(() {
                                productCategoryList[index].isAdded = true;
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              });
                            }
                            else{
                              Builder(subIndex: subIndex,index: index);
                            }



                            /* if (carts.cartmodel.isEmpty && a != productCategoryList[index].products![subIndex].farmerInformation!.id.toString()) {
                            String? a = SharedPreference.localStorage.getString("farmerid");

                            print("-----------------a2---${a}");

                                 Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                 if ( a !=
                                productCategoryList[index].products![subIndex].farmerInformation!.id.toString()) {
                                   print("-----------------a3--${a}");


                              setState(() { carts.itemsdata.clear(); });

                              // Builder(subIndex: subIndex,index: index);
                              // If the cart is empty, add the product to the cart
                              final productId = productCategoryList[index].products?[subIndex].id?.toString() ?? '';

                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              carts.addItem(
                                productId,
                                int.parse(
                                  productCategoryList[index].products?[subIndex].amount?.toString() ?? '',
                                ),
                                productCategoryList[index].id?.toString() ?? '',
                                productId,
                                productCategoryList[index].products?[subIndex].name.toString() ?? '',
                                productCategoryList[index].image.toString(),
                                productCategoryList[index].products?[subIndex].quantity.toString() ?? '',
                                productCategoryList[index].products?[subIndex].unit.toString() ?? '',
                                productCategoryList[index].products?[subIndex].farmerInformation?.id.toString() ?? '',
                              );

                              // Save the farmer ID in SharedPreferences
                              SharedPreference.localStorage.setString(
                                "farmerid",
                                productCategoryList[index].products![subIndex].farmerInformation!.id.toString(),
                              );

                              // Update the state to reflect the product was added to the cart
                              setState(() {
                                productCategoryList[index].isAdded = true;
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              });
                            } else {
                              print("-----------------a4${a}");

                              // If the cart is empty, add the product to the cart
                              final productId = productCategoryList[index].products?[subIndex].id?.toString() ?? '';

                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              carts.addItem(
                                productId,
                                int.parse(
                                  productCategoryList[index].products?[subIndex].amount?.toString() ?? '',
                                ),
                                productCategoryList[index].id?.toString() ?? '',
                                productId,
                                productCategoryList[index].products?[subIndex].name.toString() ?? '',
                                productCategoryList[index].image.toString(),
                                productCategoryList[index].products?[subIndex].quantity.toString() ?? '',
                                productCategoryList[index].products?[subIndex].unit.toString() ?? '',
                                productCategoryList[index].products?[subIndex].farmerInformation?.id.toString() ?? '',
                              );

                              // Save the farmer ID in SharedPreferences
                              SharedPreference.localStorage.setString(
                                "farmerid",productCategoryList[index].products![subIndex].farmerInformation!.id.toString(),
                              );

                              // Update the state to reflect the product was added to the cart
                              setState(() {
                                productCategoryList[index].isAdded = true;
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                              });
                            }
                          }
                          else {



                              setState(() {});
                              // If the cart is not empty, check if the new product belongs to the same farmer
                              String? a = SharedPreference.localStorage
                                  .getString("farmerid");
                              print("-----------------a5${a}");

                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                              if (a !=
                                  productCategoryList[index].products![subIndex].farmerInformation!.id.toString())
                              {
                                ///popmessage
                                // Builder(index: index,subIndex: subIndex);
                              }
                              else {}
                          }*/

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
                      ),
                    );
                  },
                ),
              ],
            );
        },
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
                      final productId = productCategoryList[index].products?[subIndex].id?.toString() ?? '';
                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                      carts.itemsdata.clear();
                      carts.addItem(
                        productId,
                        int.parse(
                          productCategoryList[index].products?[subIndex].amount?.toString() ?? '',
                        ),
                        productCategoryList[index].id?.toString() ?? '',
                        productId,
                        productCategoryList[index].products?[subIndex].name.toString() ?? '',
                        productCategoryList[index].image.toString(),
                        productCategoryList[index].products?[subIndex].quantity.toString() ?? '',
                        productCategoryList[index] .products?[subIndex].unit.toString() ??'',
                        productCategoryList[index].products?[subIndex] .farmerInformation ?.id.toString() ?? '',
                      );

                      // Save the farmer ID in SharedPreferences
                      SharedPreference.localStorage.setString(
                        "farmerid", productCategoryList[index].products![subIndex].farmerInformation!.id.toString(),
                      );

                      // Update the state to reflect the product was added to the cart
                      productCategoryList[index].isAdded = true;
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
