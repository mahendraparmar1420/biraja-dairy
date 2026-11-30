import 'package:flutter/material.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/bloc/show_product_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/state/show_Product_state.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/farmer_bottombar_screen.dart';
import '../../../Constraint/color_constraint.dart';
import '../../../Constraint/font_style_fix.dart';
import '../../../Constraint/string_constraint.dart';
import '../../../Utils/CustomFarmerBottomNavMenu.dart';
import '../../../Utils/custom_loader.dart';
import '../../../Utils/globalButton.dart';
import '../../Main Home/Menu Screen/Product/Api/bloc/delete_product_bloc.dart';
import '../../Main Home/Menu Screen/Product/Api/entity/delete_product_request.dart';
import '../../Main Home/Menu Screen/Product/Api/entity/show_Product_response.dart';
import '../../Main Home/Menu Screen/Product/update_Product.dart';
import 'Product_details_farmer.dart';

class FarmerSeeAllProduct extends StatefulWidget {
  const FarmerSeeAllProduct({Key? key}) : super(key: key);

  @override
  State<FarmerSeeAllProduct> createState() => _FarmerSeeAllProductState();
}

class _FarmerSeeAllProductState extends State<FarmerSeeAllProduct> {
  bool viewChanges = true;
  String itemCount = '0';

  ShowProductBloc showProductBloc = ShowProductBloc();
  DeleteProductBloc deleteProductBloc = DeleteProductBloc();
  DeleteProductRequest deleteProductRequest = DeleteProductRequest();
  List<ShowProductDataList> showProductListData = [];

  @override
  void initState() {
    print("init state");
    showProductBloc.showProductDs();
    viewFarmerProductListen();
    removeProductListen();
    super.initState();
  }

  /// View Farmer Product List Listener
  viewFarmerProductListen() {
    print("S1");
    showProductBloc.showProductState.listen((value) async {
      if (value.isCompleted()) {
        print('S2');
        showProductListData = value.data!.data!;
        // if (mounted) {
        //   print("S3");
        setState(() {});
        // }
      } else {}

      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// Remove Product Listener
  removeProductListen() {
    deleteProductBloc.deleteProductState.listen((value) async {
      if (value.isCompleted()) {
        // if (mounted) {
        value.data!.data!.message!.message?.showToast(context);

        setState(() {
          showProductListData.length - 1;
        });
        // }
      } else {}

      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// Stream Builder
  Widget _allShowProductMain(Size size) => StreamBuilder<ShowProductState>(
      stream: showProductBloc.showProductState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Scaffold(body: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return showProductListData.isEmpty
              ? SizedBox(
                  height: size.height,
                  child: Center(
                      child: Text(
                    "No Product!",
                    style: TextStyle(
                        fontSize: size.width * 0.07,
                        color: ColorConstraint.appSecondaryColor),
                  )))
              : mainWidget(context, size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(context, size);
        }
        return mainWidget(context, size);
      });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      // bottomNavigationBar:CustomFarmerBottomNaveMenu(index: 2),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: const SizedBox.shrink(),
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
              child: Padding(
                padding: EdgeInsets.only(right: size.height * 0.01),
                child: Icon(
                  viewChanges ? Icons.grid_view_rounded : Icons.list,
                  color: ColorConstraint.appSecondaryColor,
                  size: size.width * 0.08,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            vertical: size.height * 0.01, horizontal: size.width * 0.02),
        child: _allShowProductMain(size),
      ),
    );
  }

  /// Main Widget
  mainWidget(BuildContext context, Size size) {
    return   ListView.builder(
      itemCount: showProductListData.length,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return showProductListData[index].products!.isNotEmpty ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              showProductListData[index].name.toString(),
              style: GlobalFontStyle.productPriceFontStyle(context),
            ),
            viewChanges
                ? ListView.builder(
                    itemCount: showProductListData[index].products!.length,
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, subIndex) {
                      var showProduct = showProductListData;
                      return SizedBox(
                        child: InkWell(onTap: (){
                          AppUtils.nextScreen(context, ProductDetailsFarmerScreen(showProductListData: showProductListData,index: index,Subindex: subIndex,));
                        },
                          child: Card(
                            elevation: 2,
                            margin: EdgeInsets.symmetric(
                                vertical: size.height * 0.01,
                                horizontal: size.width * 0.01),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.015,
                                  horizontal: size.width * 0.04),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Column(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: Image.network(
                                              showProductListData[index]
                                                  .image
                                                  .toString(),
                                              height: size.height * 0.12,
                                              width: size.width * 0.3,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(width: size.width * 0.04),
                                      Flexible(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              showProductListData[index]
                                                  .products![subIndex]
                                                  .name
                                                  .toString(),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: GlobalFontStyle
                                                  .productTitleFontStyle(context),
                                            ),
                                            SizedBox(height: size.height * 0.009),
                                            Text(
                                              "${showProductListData[index].products![subIndex].quantity.toString()} ${showProductListData[index].products![subIndex].unit.toString()}",
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: GlobalFontStyle
                                                  .productQuantityFontStyle(
                                                      context),
                                            ),
                                            SizedBox(height: size.height * 0.009),
                                            Text(
                                              '${StringConstraint.rs} ${showProductListData[index].products![subIndex].amount.toString()}/-',
                                              style: GlobalFontStyle
                                                  .productPriceFontStyle(context),
                                            ),
                                            SizedBox(height: size.height * 0.005),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GlobalButton(
                                        onTap: () {
                                          AppUtils.nextScreen(
                                              context,
                                              UpdateProduct(
                                                id: showProductListData[index]
                                                    .products![subIndex]
                                                    .id
                                                    .toString(),
                                                title: showProductListData[index]
                                                    .products![subIndex]
                                                    .name
                                                    .toString(),
                                                description:
                                                    showProductListData[index]
                                                        .products![subIndex]
                                                        .description
                                                        .toString(),
                                                productPrice:
                                                    showProductListData[index]
                                                        .products![subIndex]
                                                        .amount
                                                        .toString(),
                                                quantity:
                                                    showProductListData[index]
                                                        .products![subIndex]
                                                        .quantity
                                                        .toString(),
                                                unit: showProductListData[index]
                                                    .products![subIndex]
                                                    .unit
                                                    .toString(),
                                                masterProductName:
                                                    showProductListData[index]
                                                        .name
                                                        .toString(),
                                                // unit: ,
                                              ));
                                        },
                                        buttonName: "Update",
                                        height: size.height * 0.04,
                                        width: size.width * 0.4,
                                        borderWidth: size.height * 0.002,
                                        fontSize: size.height * 0.02,
                                        color: ColorConstraint.appSecondaryColor,
                                        textColor:
                                            ColorConstraint.appPrimaryColor,
                                        borderColor:
                                            ColorConstraint.appPrimaryColor,
                                      ),
                                      GlobalButton(
                                        onTap: () {
                                          showDialog(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                    title: Center(
                                                        child: Text("Confirmation")),
                                                    contentPadding:
                                                        EdgeInsets.all(15),
                                                    content: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        const Text(
                                                            "Are you sure you want to Delete this Product?"),
                                                      ],
                                                    ),
                                                    actions: <Widget>[
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          ElevatedButton(
                                                            onPressed: () {
                                                              AppUtils.backScreen(
                                                                  context);
                                                            },
                                                            style: ElevatedButton
                                                                .styleFrom(
                                                              primary: Colors
                                                                  .white, // Button color
                                                              onPrimary: Colors
                                                                  .black, // Text color
                                                              side: BorderSide(
                                                                  color: Colors
                                                                      .black), // Border color
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            20), // Rounded shape
                                                              ),
                                                              minimumSize: Size(
                                                                  85,
                                                                  0), // Decrease button width
                                                            ),
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(10),
                                                              child: const Text(
                                                                  "No"),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: size.width *
                                                                  0.1),
                                                          ElevatedButton(
                                                            onPressed: () {
                                                              deleteProductRequest
                                                                      .id =
                                                                  showProductListData[
                                                                          index]
                                                                      .products![
                                                                          subIndex]
                                                                      .id
                                                                      .toString();
                                                              deleteProductBloc
                                                                  .deleteProductDs(
                                                                      deleteProductRequest:
                                                                          deleteProductRequest);
                                                              Navigator.of(
                                                                  context)
                                                                  .pop();
                                                              setState(() {});
                                                              showProductBloc
                                                                  .showProductDs();
                                                              viewFarmerProductListen();


                                                            },
                                                            style: ElevatedButton
                                                                .styleFrom(
                                                              primary: Colors
                                                                  .red, // Button color
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            20), // Rounded shape
                                                              ),
                                                              minimumSize: Size(
                                                                  85,
                                                                  0), // Decrease button width
                                                            ),
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(10),
                                                              child: const Text(
                                                                  "Yes"),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                          height: size.height *
                                                              0.015),
                                                    ],
                                                  )
                                              );
                                        },
                                        buttonName: "Delete",
                                        height: size.height * 0.04,
                                        width: size.width * 0.4,
                                        borderWidth: size.height * 0.002,
                                        fontSize: size.height * 0.02,
                                        color: ColorConstraint.appSecondaryColor,
                                        textColor:
                                            ColorConstraint.appPrimaryColor,
                                        borderColor:
                                            ColorConstraint.appPrimaryColor,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                      //FarmerProductListView(size: size,productData: showProduct,index: index,subIndex: subIndex,);
                    },
                  )
                : GridView.builder(
                    itemCount: showProductListData[index].products!.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.only(top: size.height * 0.01),
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: size.width / (size.height / 1.13),
                      crossAxisSpacing: size.width * 0.01,
                      mainAxisSpacing: size.height * 0.01,
                    ),
                    itemBuilder: (context, subIndex) {
                      return Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.02),
                        child: InkWell(onTap: (){
                          AppUtils.nextScreen(context, ProductDetailsFarmerScreen(showProductListData: showProductListData,index: index,Subindex: subIndex,));
                        },
                          child: Container(
                            width: size.width * 0.90,
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.01,
                                horizontal: size.width * 0.016),
                            decoration: BoxDecoration(
                                // color: Colors.black,
                                borderRadius:
                                    BorderRadius.circular(size.height * 0.03),
                                border: Border.all(
                                    color: ColorConstraint.appSecondaryColor)),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(size.height * 0.02),
                                  child: AspectRatio(
                                    aspectRatio: size.width / (size.height / 2.5),
                                    child: Image.network(
                                      showProductListData[index].image.toString(),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: size.width,
                                  padding: EdgeInsets.only(
                                    left: size.height * 0.02,
                                    right: size.height * 0.02,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        showProductListData[index]
                                            .products![subIndex]
                                            .name
                                            .toString(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            GlobalFontStyle.productTitleFontStyle(
                                                context),
                                      ),
                                      SizedBox(height: size.height * 0.007),
                                      Text(
                                        "${showProductListData[index].products![subIndex].quantity.toString()} ${showProductListData[index].products![subIndex].unit.toString()}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GlobalFontStyle
                                            .productQuantityFontStyle(context),
                                      ),
                                      SizedBox(height: size.height * 0.007),
                                      Text(
                                        "${StringConstraint.rs} ${showProductListData[index].products![subIndex].amount.toString()}/-",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            GlobalFontStyle.productPriceFontStyle(
                                                context),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: size.height * 0.007),
                                GlobalButton(
                                  onTap: () {
                                    AppUtils.nextScreen(
                                        context,
                                        UpdateProduct(
                                          id: showProductListData[index]
                                              .products![subIndex]
                                              .id
                                              .toString(),
                                          title: showProductListData[index]
                                              .products![subIndex]
                                              .name
                                              .toString(),
                                          description: showProductListData[index]
                                              .products![subIndex]
                                              .description
                                              .toString(),
                                          productPrice: showProductListData[index]
                                              .products![subIndex]
                                              .amount
                                              .toString(),
                                          quantity: showProductListData[index]
                                              .products![subIndex]
                                              .quantity
                                              .toString(),
                                          unit: showProductListData[index]
                                              .products![subIndex]
                                              .unit
                                              .toString(),
                                          masterProductName:
                                              showProductListData[index]
                                                  .name
                                                  .toString(),
                                          // unit: ,
                                        ));
                                  },
                                  buttonName: "Update",
                                  height: size.height * 0.04,
                                  width: size.width * 0.4,
                                  borderWidth: size.height * 0.002,
                                  fontSize: size.height * 0.02,
                                  color: ColorConstraint.appSecondaryColor,
                                  textColor: ColorConstraint.appPrimaryColor,
                                  borderColor: ColorConstraint.appPrimaryColor,
                                ),
                                SizedBox(height: size.height * 0.007),
                                GlobalButton(
                                  onTap: () {
                                    showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                              title: Center(
                                                  child: Text("Confirmation")),
                                              contentPadding: EdgeInsets.all(15),
                                              content: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Text(
                                                      "Are you sure you want to Delete this Product?"),
                                                ],
                                              ),
                                              actions: <Widget>[
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        AppUtils.backScreen(
                                                            context);
                                                      },
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        primary: Colors
                                                            .white, // Button color
                                                        onPrimary: Colors
                                                            .black, // Text color
                                                        side: BorderSide(
                                                            color: Colors
                                                                .black), // Border color
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  20), // Rounded shape
                                                        ),
                                                        minimumSize: Size(85,
                                                            0), // Decrease button width
                                                      ),
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                                10),
                                                        child: const Text("No"),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width: size.width * 0.1),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        setState(() {});
                                                        deleteProductRequest.id =
                                                            showProductListData[
                                                                    index]
                                                                .products![
                                                                    subIndex]
                                                                .id
                                                                .toString();
                                                        deleteProductBloc
                                                            .deleteProductDs(
                                                                deleteProductRequest:
                                                                    deleteProductRequest);

                                                        Navigator.of(context)
                                                            .pop();
                                                        setState(() {});
                                                        showProductBloc
                                                            .showProductDs();
                                                        viewFarmerProductListen();
                                                        //   showProductListData.removeAt(index);


                                                      },
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        primary: Colors
                                                            .red, // Button color
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  20), // Rounded shape
                                                        ),
                                                        minimumSize: Size(85,
                                                            0), // Decrease button width
                                                      ),
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                                10),
                                                        child: const Text("Yes"),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                    height: size.height * 0.015),
                                              ],
                                            )

                                        // AlertDialog(title: const Text("Delete"),
                                        //   content:  Column(
                                        //     mainAxisSize: MainAxisSize.min,
                                        //     children: [
                                        //       const Divider(thickness: 1),
                                        //       SizedBox(height: size.height * 0.01),
                                        //
                                        //       Text(
                                        //           "Are you sure, do you want to Delete this Product ?"),
                                        //       SizedBox(height: size.height * 0.01),
                                        //
                                        //       const Divider(thickness: 1),
                                        //
                                        //     ],
                                        //   ),
                                        //   actions: <Widget>[
                                        //     Row(
                                        //       mainAxisAlignment: MainAxisAlignment
                                        //           .spaceBetween,
                                        //       children: [
                                        //         ElevatedButton(
                                        //           onPressed: () {
                                        //             AppUtils.backScreen(context);
                                        //           },
                                        //           style: ElevatedButton.styleFrom(
                                        //             primary: Colors.white, // Button color
                                        //             onPrimary: Colors.black, // Text color
                                        //             side: BorderSide(color: Colors.black), // Border color
                                        //           ),
                                        //           child: Container(
                                        //
                                        //             padding: const EdgeInsets.all(14),
                                        //             child: const Text("No"),
                                        //           ),
                                        //         ),
                                        //         ElevatedButton(
                                        //           onPressed: () {
                                        //             deleteProductRequest.id =
                                        //                 showProductListData[index]
                                        //                     .products![subIndex].id
                                        //                     .toString();
                                        //             deleteProductBloc.deleteProductDs(
                                        //                 deleteProductRequest: deleteProductRequest);
                                        //             showProductBloc.showProductDs();
                                        //             viewFarmerProductListen();
                                        //             //   showProductListData.removeAt(index);
                                        //             setState(() {});
                                        //
                                        //             Navigator.of(context).pop();
                                        //           },
                                        //           style: ElevatedButton.styleFrom(
                                        //             primary: Colors.red, // Button color
                                        //           ),
                                        //           child: Container(
                                        //             padding: const EdgeInsets.all(14),
                                        //             child: const Text("Yes"),
                                        //           ),
                                        //         ),
                                        //       ],
                                        //     ),
                                        //   ],
                                        // )
                                        );
                                  },
                                  buttonName: "Delete",
                                  height: size.height * 0.04,
                                  width: size.width * 0.4,
                                  borderWidth: size.height * 0.002,
                                  fontSize: size.height * 0.02,
                                  color: ColorConstraint.appSecondaryColor,
                                  textColor: ColorConstraint.appPrimaryColor,
                                  borderColor: ColorConstraint.appPrimaryColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ): SizedBox.shrink();
      },
    );
  }
}
