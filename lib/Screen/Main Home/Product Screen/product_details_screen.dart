import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/Api/bloc/product_detail_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/Api/state/product_detail_state.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/api/bloc/similar_product_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/api/entity/similar_product_request.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:provider/provider.dart';
import '../../../Utils/bottombar_screen.dart';
import '../../../Utils/custom_loader.dart';
import '../../../main.dart';
import '../../../new_model/cart_model_provider.dart';
import '../Cart Screen/Model/cart_view_model.dart';
import '../Home Screen/home_screen.dart';
import 'Api/entity/product_detail_response.dart';
import 'api/entity/similar_product_reponse.dart';
import 'api/state/similar_product_state.dart';





class ProductDetailsScreen extends StatefulWidget {
  int? qty = 0;
  final String? farmerId;
  final String? productId;
  final String? masterCategoryId;
  ProductDetailsScreen(
      {Key? key, this.farmerId, this.productId, this.masterCategoryId})
      : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late CartViewModel _cartViewModel;

  SimilarProductListBloc similarProductListBloc = SimilarProductListBloc();
  SimilarProductRequest similarProductRequest = SimilarProductRequest();
  List<SimilarProductListData> similarProductList = [];
  ProductDetailBloc productDetailBloc = ProductDetailBloc();
  // List<ViewProductData> productData = [];
  ProductDetailData productData = ProductDetailData();
  int index = 0;

  listenForViewProductList() {
    productDetailBloc.productDetailDataState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          productData = value.data!.data!;
          print("product list Data is ${productData}");
        } else {}
      }
      if (value.isError()) {
        // AppUtils.instance.popScreen(context);
        StringConstraint.somethingWrong2.showToast(context);
      }
    });
  }

  getData({
    //  required String masterProductId,
    required String productId,
  }) {
    listenForViewProductList();
    productDetailBloc.productDetailDataDS(
      productId: productId,
    );
  }

  /// View Similar Product Listener
  viewSimilarProductListen() {
    similarProductListBloc.similarProductState.listen((value) async {
      if (value.isCompleted()) {
        similarProductList = value.data!.data!;
        if (mounted) {
          setState(() {});
        }
      } else {}
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll() {
    similarProductRequest.product_id= widget.productId;
    similarProductRequest.farmerId = widget.farmerId;
    similarProductListBloc.similarProductDs(
        similarProductRequest: similarProductRequest);
    viewSimilarProductListen();
  }

  /// Stream Builder
  Widget _similarProductMain(Size size) => StreamBuilder<SimilarProductState>(
      stream: similarProductListBloc.similarProductState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return CustomLoader(size: size.width * 0.2);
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
  void initState() {
    print("master product Id is ${widget.masterCategoryId}");
    print("product IS is ${widget.productId}");

    // TODO: implement initState
    getAll();
    _cartViewModel = Provider.of<CartViewModel>(context, listen: false);
    _cartViewModel.getData();

    carts.cartmodel = carts.items.values.toList();
    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
    getData(
      //  masterProductId:widget.masterCategoryId.toString(),
        productId: widget.productId.toString());
    super.initState();
  }

  bool expanded = false;

  /// Stream Builder
  Widget _viewProductList(Size size) => StreamBuilder<ProductDetailState>(
      stream: productDetailBloc.productDetailDataState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Scaffold(body: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget1(context, size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget1(context, size);
        }
        return mainWidget1(context, size);
      });

  @override
  Widget build(BuildContext context) {
    print("itemsssssssssssssssssss--------------->${carts.items[productData.id?.toString()]?.quantity ?? 0}");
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

  mainWidget1(BuildContext context, Size size) {
    return  WillPopScope(
      onWillPop: onWillPop,
      child:
      Scaffold(
        // bottomNavigationBar: CustomBottomNaveMenu(index: 0),
        body: Column(
          children: [
            AppBarWidget(
              icon: Icons.arrow_back,
              appName: StringConstraint.productDetails,
              onTap:onWillPop
                  // () => AppUtils.nextScreenBackRemove(context, HomeScreen()),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.015,
                      horizontal: size.width * 0.03),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Image
                      Container(
                        width: size.width,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(size.height * 0.02),
                          child: Image.network(
                            productData.productCategory!.imageNameUrl.toString(),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.006),

                      /// Product name
                      Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildColumn(
                                  size: size,
                                  text: productData.name.toString(),
                                  textStyle:
                                  GlobalFontStyle.productDetailsFontStyle(
                                      context),
                                  heading:"${StringConstraint.name}:" ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      /// price
                                      buildColumn(
                                          size: size,
                                          text: "${StringConstraint.rs}"
                                              "${productData.amount.toString()}",
                                          textStyle:
                                          GlobalFontStyle.productDetailsFontStyle(
                                              context),
                                          heading:"${StringConstraint.price}:"),

                                      /// Product Quantity
                                      buildColumn(
                                          size: size,
                                          text:
                                          "${productData.quantity.toString()} ${productData.unit.toString()}",
                                          textStyle:
                                          GlobalFontStyle.productDetailsFontStyle(
                                              context),
                                          heading:"${StringConstraint.quantity}:"),

                                    ],
                                  ),
                                ],
                              ),

                              /// Farmer Name
                              buildColumn(
                                  size: size,
                                  text:
                                  productData.farmerInformation!.name
                                      .toString(),
                                  textStyle:
                                  GlobalFontStyle.productDetailsFontStyle(
                                      context),
                                  heading: StringConstraint.farmerName),
                            ],
                          ),
                          // SizedBox(
                          //   width: size.width * 0.07,
                          // ),


                        ],
                      ),

                      /// Add To Cart
                      Container(
                        child: carts.itemsdata
                            .containsKey(productData.id.toString() ?? '')
                            ? Card(
                          elevation: 2,
                          child: SizedBox(
                            // color: Colors.yellow,
                            height: size.height * 0.045,
                            width: size.width * 0.30,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      final productId =
                                          productData.id?.toString() ??
                                              '';
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());
                                      final cartItem =
                                      carts.items[productId];
                                      if (cartItem != null &&
                                          cartItem.quantity == 1) {
                                        carts.removeSingleItem(
                                            productId);
                                        setState(() {
                                          productData.isAdded = false;
                                          Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                        });
                                      } else if (cartItem != null) {
                                        carts.removeSingleItem(
                                            productId);
                                        Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                      }
                                    });
                                  },
                                  child: const Icon(
                                    Icons.remove,
                                    color: Colors.green,
                                  ),
                                ),
                                Text(
                                  (carts.items[productData.id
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
                                    setState(() {
                                      final productId =
                                          productData.id?.toString() ??
                                              '';
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                      carts.addItem(
                                        productId,
                                        int.parse(productData.amount
                                            ?.toString() ??
                                            '0'),
                                        productData.id?.toString() ??
                                            '',
                                        productId,
                                        productData.name?.toString() ??
                                            '',
                                        productData.productCategory
                                            ?.imageNameUrl
                                            .toString() ??
                                            '',
                                        productData.quantity
                                            ?.toString() ??
                                            '',
                                        productData.unit?.toString() ??
                                            '',
                                        productData
                                            .farmerInformation?.id
                                            .toString() ??
                                            '',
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
                          onTap: () {
                            // Check if the cart is empty
                            if (carts.cartmodel.isEmpty) {
                              String? a = SharedPreference.localStorage
                                  .getString("farmerid");
                              if (a !=
                                  productData.farmerInformation!.id.toString()) {
                                setState(() {
                                  carts.itemsdata.clear();

                                });

                                // If the cart is empty, add the product to the cart
                                final productId = productData
                                    .id
                                    ?.toString() ??
                                    '';
                                carts.addItem(
                                  productId,
                                  int.parse(productData
                                      .amount
                                      ?.toString() ??
                                      '0'),
                                  productData
                                      .id
                                      ?.toString() ??
                                      '',
                                  productId,
                                  productData
                                      .name
                                      ?.toString() ??
                                      '',
                                  productData
                                      .productCategory
                                      ?.imageNameUrl
                                      .toString() ??
                                      '',
                                  productData
                                      .quantity
                                      ?.toString() ??
                                      '',
                                  productData
                                      .unit
                                      ?.toString() ??
                                      '',
                                  productData.farmerInformation?.id.toString() ?? '',

                                );
                                // Save the farmer ID in SharedPreferences
                                SharedPreference.localStorage.setString(
                                    "farmerid",
                                    productData.farmerInformation!.id.toString()
                                );

                                // Update the state to reflect the product was added to the cart
                                setState(() {
                                  productData.isAdded = true;
                                });
                              } else {
                                // If the cart is empty, add the product to the cart
                                final productId = productData
                                    .id
                                    ?.toString() ??
                                    '';
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                carts.addItem(
                                  productId,
                                  int.parse(productData
                                      .amount
                                      ?.toString() ??
                                      '0'),
                                  productData
                                      .id
                                      ?.toString() ??
                                      '',
                                  productId,
                                  productData
                                      .name
                                      ?.toString() ??
                                      '',
                                  productData
                                      .productCategory
                                      ?.imageNameUrl
                                      .toString() ??
                                      '',
                                  productData
                                      .quantity
                                      ?.toString() ??
                                      '',
                                  productData
                                      .unit
                                      ?.toString() ??
                                      '',
                                  productData.farmerInformation?.id.toString() ?? '',

                                );
                                // Save the farmer ID in SharedPreferences
                                SharedPreference.localStorage.setString(
                                    "farmerid",
                                    productData.farmerInformation!.id.toString()
                                );

                                // Update the state to reflect the product was added to the cart
                                setState(() {
                                  productData.isAdded = true;
                                  Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                });
                              }
                            } else {
                              setState(() {});
                              // If the cart is not empty, check if the new product belongs to the same farmer
                              String? a = SharedPreference.localStorage
                                  .getString("farmerid");
                              if (a !=
                                  productData.farmerInformation!.id.toString()) {
                                setState(() {});
                                // If the new product belongs to a different farmer, clear the cart and add the new product
                                final productId = productData
                                    .id
                                    ?.toString() ??
                                    '';
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                setState(() {
                                  carts.itemsdata.clear();
                                  carts.addItem(
                                    productId,
                                    int.parse(productData
                                        .amount
                                        ?.toString() ??
                                        '0'),
                                    productData
                                        .id
                                        ?.toString() ??
                                        '',
                                    productId,
                                    productData
                                        .name
                                        ?.toString() ??
                                        '',
                                    productData
                                        .productCategory
                                        ?.imageNameUrl
                                        .toString() ??
                                        '',
                                    productData
                                        .quantity
                                        ?.toString() ??
                                        '',
                                    productData
                                        .unit
                                        ?.toString() ??
                                        '',
                                    productData.farmerInformation?.id.toString() ?? '',

                                  );
                                });

                                // Save the farmer ID in SharedPreferences
                                SharedPreference.localStorage.setString(
                                  "farmerid",
                                  productData.farmerInformation!.id.toString(),
                                );

                                // Update the state to reflect the product was added to the cart
                                setState(() {
                                  productData.isAdded = true;
                                  Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                });
                              } else {
                                setState(() {});
                                // If the new product belongs to the same farmer, simply add it to the cart
                                final productId = productData
                                    .id
                                    ?.toString() ??
                                    '';
                                Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                carts.addItem(
                                  productId,
                                  int.parse(productData
                                      .amount
                                      ?.toString() ??
                                      '0'),
                                  productData
                                      .id
                                      ?.toString() ??
                                      '',
                                  productId,
                                  productData
                                      .name
                                      ?.toString() ??
                                      '',
                                  productData
                                      .productCategory
                                      ?.imageNameUrl
                                      .toString() ??
                                      '',
                                  productData
                                      .quantity
                                      ?.toString() ??
                                      '',
                                  productData
                                      .unit
                                      ?.toString() ??
                                      '',
                                  productData.farmerInformation?.id.toString() ?? '',

                                );                                       // Save the farmer ID in SharedPreferences
                                SharedPreference.localStorage.setString(
                                  "farmerid",
                                  productData.farmerInformation!.id.toString(),
                                );

                                // Update the state to reflect the product was added to the cart
                                setState(() {
                                  productData.isAdded = true;
                                  Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                });
                              }
                            }
                          },
                          child: Card(
                            color: ColorConstraint.appSecondaryColor,
                            elevation: 3,
                            child: SizedBox(
                              height: size.height * 0.05,
                              width: size.width * 0.40,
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
                      SizedBox(height: size.height * 0.007),

                      const Divider(color: ColorConstraint.appDivider),

                      /// Product Description

                      Text(
                        "${StringConstraint.description} :",
                        style: GlobalFontStyle.productTitleFontStyle(context),
                      ),

                      ExpandableText(
                        productData.description.toString(),
                        expandText: 'See More',
                        collapseText: 'See Less',
                        maxLines: 3,
                      ),

                      const Divider(color: ColorConstraint.appDivider),

                      /// Similar Seller
                      _similarProductMain(size),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Main Widget


  mainWidget(BuildContext context, Size size) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      similarProductList.isEmpty ? SizedBox():
      Text(
        "Similar Seller",
        style: GlobalFontStyle.productTitleFontStyle(context),
      ),
      SizedBox(height: size.height * 0.009),
      /// Similar Seller View
      SizedBox(
        height: size.height * 0.43,
        child:
        ListView.builder(
          itemCount: similarProductList.length,
          shrinkWrap: true,
          padding: EdgeInsets.only(top: size.height * 0.01),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.01),
              child: Container(
                width: size.width * 0.54,
                padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.01,
                    horizontal: size.width * 0.01),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size.height * 0.03),
                    border:
                    Border.all(color: ColorConstraint.appSecondaryColor)),
                child: Column(
                  children: [
                    /// image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(size.height * 0.02),
                      child: AspectRatio(
                        aspectRatio: size.width / (size.height / 2.5),
                        child: Image.network(
                          similarProductList[index].imageUrl.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      width: size.width,
                      padding: EdgeInsets.only(
                          left: size.height * 0.02,
                          right: size.height * 0.02,
                          top: size.height * 0.01),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            similarProductList[index].name.toString(),
                            overflow: TextOverflow.ellipsis,
                            style:
                            GlobalFontStyle.productTitleFontStyle(context),
                          ),
                          SizedBox(height: size.height * 0.007),
                          Text(
                            "${similarProductList[index].quantity.toString()} ${similarProductList[index].unit.toString()}",
                            style: GlobalFontStyle.productQuantityFontStyle(
                                context),
                          ),
                          SizedBox(height: size.height * 0.007),

                          ///price
                          Text(
                            "${StringConstraint.rs} ${similarProductList[index].amount.toString()}/-",
                            //"${StringConstraint.rs} ${index == 0 ? 330 : 300 + 10 * index}/-",
                            style:
                            GlobalFontStyle.productPriceFontStyle(context),
                          ),
                          SizedBox(height: size.height * 0.007),
                          Container(
                            // color: Colors.yellow,
                            child: carts.itemsdata.containsKey(
                                similarProductList[index].id?.toString() ??
                                    '')
                                ? Card(
                              elevation: 2,
                              child: SizedBox(
                                // color: Colors.yellow,
                                height: size.height * 0.045,
                                width: size.width * 0.35,
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          final productId =
                                              similarProductList[index]
                                                  .id
                                                  ?.toString() ??
                                                  '';
                                          Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                          final cartItem =
                                          carts.items[productId];
                                          if (cartItem != null &&
                                              cartItem.quantity == 1) {
                                            carts.removeSingleItem(
                                                productId);
                                            setState(() {
                                              similarProductList[index]
                                                  .isAdded = false;
                                              Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                            });
                                          } else if (cartItem != null) {
                                            carts.removeSingleItem(
                                                productId);
                                            Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                          }
                                        });
                                      },
                                      child: const Icon(
                                        Icons.remove,
                                        color: Colors.green,
                                      ),
                                    ),
                                    Text(
                                      (carts
                                          .items[
                                      similarProductList[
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
                                        setState(() {
                                          final productId =
                                              similarProductList[index]
                                                  .id
                                                  ?.toString() ??
                                                  '';
                                          Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                          carts.addItem(
                                              productId,
                                              int.parse(
                                                  similarProductList[index]
                                                      .amount
                                                      ?.toString() ??
                                                      '0'),
                                              similarProductList[index]
                                                  .id
                                                  ?.toString() ??
                                                  '',
                                              productId,
                                              similarProductList[index]
                                                  .name
                                                  ?.toString() ??
                                                  '',
                                              similarProductList[index]
                                                  .imageUrl
                                                  ?.toString() ??
                                                  '',
                                              similarProductList[index]
                                                  .quantity
                                                  ?.toString() ??
                                                  '',
                                              similarProductList[index]
                                                  .unit
                                                  ?.toString() ??
                                                  '',
                                              widget.farmerId.toString()
                                          );
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            )


                                :InkWell(
                              onTap: () {
                                // Check if the cart is empty
                                if (carts.cartmodel.isEmpty) {
                                  String? a = SharedPreference.localStorage
                                      .getString("farmerid");
                                  if (a !=
                                      widget.farmerId.toString()) {
                                    setState(() {
                                      carts.itemsdata.clear();

                                    });

                                    // If the cart is empty, add the product to the cart
                                    final productId = similarProductList[index]
                                        .id?.toString() ??
                                        '';
                                    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    carts.addItem(
                                      productId,
                                      int.parse(
                                          similarProductList[index]
                                              .amount
                                              ?.toString() ??
                                              '0'),
                                      similarProductList[index]
                                          .id
                                          ?.toString() ??
                                          '',
                                      productId,
                                      similarProductList[index]
                                          .name
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .imageUrl
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .quantity
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .unit
                                          ?.toString() ??
                                          '',
                                      widget.farmerId.toString(),
                                    );

                                    // Save the farmer ID in SharedPreferences
                                    SharedPreference.localStorage.setString(
                                      "farmerid",
                                      widget.farmerId.toString(),
                                    );

                                    // Update the state to reflect the product was added to the cart
                                    setState(() {
                                      similarProductList[index].isAdded = true;
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    });
                                  } else {
                                    // If the cart is empty, add the product to the cart
                                    final productId = similarProductList[index]
                                        .id?.toString() ??
                                        '';
                                    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    carts.addItem(
                                      productId,
                                      int.parse(
                                          similarProductList[index]
                                              .amount
                                              ?.toString() ??
                                              '0'),
                                      similarProductList[index]
                                          .id
                                          ?.toString() ??
                                          '',
                                      productId,
                                      similarProductList[index]
                                          .name
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .imageUrl
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .quantity
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .unit
                                          ?.toString() ??
                                          '',
                                      widget.farmerId.toString(),
                                    );

                                    // Save the farmer ID in SharedPreferences
                                    SharedPreference.localStorage.setString(
                                      "farmerid",
                                      widget.farmerId.toString(),
                                    );

                                    // Update the state to reflect the product was added to the cart
                                    setState(() {
                                      similarProductList[index].isAdded = true;
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    });
                                  }
                                } else {
                                  setState(() {});
                                  // If the cart is not empty, check if the new product belongs to the same farmer
                                  String? a = SharedPreference.localStorage
                                      .getString("farmerid");
                                  if (a !=
                                      widget.farmerId.toString()) {
                                    setState(() {});
                                    // If the new product belongs to a different farmer, clear the cart and add the new product
                                    final productId = similarProductList[index]
                                        .id?.toString() ??
                                        '';
                                    Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    setState(() {
                                      carts.itemsdata.clear();
                                      carts.addItem(
                                        productId,
                                        int.parse(
                                            similarProductList[index]
                                                .amount
                                                ?.toString() ??
                                                '0'),
                                        similarProductList[index]
                                            .id
                                            ?.toString() ??
                                            '',
                                        productId,
                                        similarProductList[index]
                                            .name
                                            ?.toString() ??
                                            '',
                                        similarProductList[index]
                                            .imageUrl
                                            ?.toString() ??
                                            '',
                                        similarProductList[index]
                                            .quantity
                                            ?.toString() ??
                                            '',
                                        similarProductList[index]
                                            .unit
                                            ?.toString() ??
                                            '',
                                        widget.farmerId.toString(),
                                      );
                                    });

                                    // Save the farmer ID in SharedPreferences
                                    SharedPreference.localStorage.setString(
                                      "farmerid",
                                      widget.farmerId.toString(),
                                    );

                                    // Update the state to reflect the product was added to the cart
                                    setState(() {
                                      similarProductList[index].isAdded = true;
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    });
                                  } else {
                                    setState(() {});
                                    // If the new product belongs to the same farmer, simply add it to the cart
                                    final productId = similarProductList[index]
                                        .id?.toString() ??
                                        '';
                                    carts.addItem(
                                      productId,
                                      int.parse(
                                          similarProductList[index]
                                              .amount
                                              ?.toString() ??
                                              '0'),
                                      similarProductList[index]
                                          .id
                                          ?.toString() ??
                                          '',
                                      productId,
                                      similarProductList[index]
                                          .name
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .imageUrl
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .quantity
                                          ?.toString() ??
                                          '',
                                      similarProductList[index]
                                          .unit
                                          ?.toString() ??
                                          '',
                                      widget.farmerId.toString(),
                                    );

                                    // Save the farmer ID in SharedPreferences
                                    SharedPreference.localStorage.setString(
                                      "farmerid",
                                      widget.farmerId.toString(),
                                    );

                                    // Update the state to reflect the product was added to the cart
                                    setState(() {
                                      similarProductList[index].isAdded = true;
                                      Provider.of<StringChanges>(context,listen: false).changeString(carts.items.length.toString());

                                    });
                                  }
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
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      SizedBox(height: size.height * 0.009),
    ]);
  }

  Widget buildColumn(
      {required Size size,
        required String text,
        required TextStyle textStyle,
        required String heading}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          overflow: TextOverflow.ellipsis,
          style: GlobalFontStyle.productTitleFontStyle(context),
        ),
        SizedBox(
          width: size.width * 0.015,
        ),
        Text(
          text,
          overflow: TextOverflow.ellipsis,
          style:  GlobalFontStyle.productTitleFontStyle1(context),
        ),
        SizedBox(height: size.height * 0.04,),
      ],

    );

  }
}
