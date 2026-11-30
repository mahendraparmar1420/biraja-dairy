import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import '../../../Constraint/color_constraint.dart';
import '../../Main Home/Menu Screen/Product/Api/bloc/show_product_bloc.dart';
import '../../Main Home/Menu Screen/Product/Api/entity/show_Product_response.dart';
import 'farmer_see_all_product.dart';

class ProductDetailsFarmerScreen extends StatefulWidget {
  final String? farmerId;
  final String? productId;
  final String? masterCategoryId;
  final List<ShowProductDataList>? showProductListData;
  final int? index;
  final int? Subindex;

  const ProductDetailsFarmerScreen(
      {Key? key, this.farmerId, this.productId, this.masterCategoryId,this.showProductListData, this.index, this.Subindex})
      : super(key: key);

  @override
  State<ProductDetailsFarmerScreen> createState() => _ProductDetailsFarmerScreenState();
}

class _ProductDetailsFarmerScreenState extends State<ProductDetailsFarmerScreen> {

  @override
  void initState() {
    print("master product Id is ${widget.masterCategoryId}");
    print("product IS is ${widget.productId}");

    // TODO: implement initState
      //  masterProductId:widget.masterCategoryId.toString(),
       super.initState();
  }

  bool expanded = false;

  /// Stream Builder
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return mainWidget1(context,size);
  }

  mainWidget1(BuildContext context, Size size) {
    return  WillPopScope(
      onWillPop: () async {
        AppUtils.nextScreenBackRemove(context, FarmerSeeAllProduct());
        return false;
      },
      child:
      // Scaffold(
      //   body: Column(
      //     children: [
      //       AppBarWidget(
      //         icon: Icons.arrow_back,
      //         appName: StringConstraint.productDetails,
      //         onTap: () => AppUtils.nextScreenBackRemove(context, FarmerSeeAllProduct()),
      //       ),
      //       Expanded(
      //         child: SingleChildScrollView(
      //           child: Padding(
      //             padding: EdgeInsets.symmetric(
      //                 vertical: size.height * 0.015,
      //                 horizontal: size.width * 0.03),
      //             child: Column(
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: [
      //                 /// Image
      //                 Container(
      //                   width: size.width,
      //                   child: ClipRRect(
      //                     borderRadius: BorderRadius.circular(size.height * 0.02),
      //                     child: Image.network(
      //                       widget.showProductListData![widget.index!]
      //                           .image
      //                           .toString(),
      //                       fit: BoxFit.fill,
      //                     ),
      //                   ),
      //                 ),
      //                 SizedBox(height: size.height * 0.02),
      //
      //                 /// Product name
      //                 Row(
      //                   children: [
      //                     Column(
      //                       mainAxisAlignment: MainAxisAlignment.start,
      //                       crossAxisAlignment: CrossAxisAlignment.start,
      //                       children: [
      //                         /// Category Name
      //                         buildColumn(
      //                             size: size,
      //                             text: widget.showProductListData![widget.index!].name.toString(),
      //                             textStyle:
      //                             GlobalFontStyle.productDetailsFontStyle(
      //                                 context),
      //                             heading: "Category:"),
      //
      //                         buildColumn(
      //                             size: size,
      //                             text:
      //                             widget.showProductListData![widget.index!]
      //                                 .products![widget.Subindex!]
      //                                 .name
      //                                 .toString(),
      //                             textStyle:
      //                             GlobalFontStyle.productDetailsFontStyle(
      //                                 context),
      //                             heading:"${StringConstraint.name}:" ),
      //
      //                         Row(
      //                           mainAxisAlignment: MainAxisAlignment.end,
      //                           children: [
      //                             Column(
      //                               crossAxisAlignment: CrossAxisAlignment.start,
      //                               children: [
      //
      //                                 /// price
      //                                 buildColumn(
      //                                     size: size,
      //                                     text: "${StringConstraint.rs}"
      //                                         "${widget.showProductListData![widget.index!].products![widget.Subindex!].amount.toString()}",
      //                                     textStyle:
      //                                     GlobalFontStyle.productDetailsFontStyle(
      //                                         context),
      //                                     heading:"${StringConstraint.price}:"),
      //
      //                                 /// Product Quantity
      //                                 buildColumn(
      //                                     size: size,
      //                                     text: "${widget.showProductListData![widget.index!].products![widget.Subindex!].quantity.toString()}"
      //                                         "${widget.showProductListData![widget.index!].products![widget.Subindex!].unit.toString()}",
      //                                     textStyle:
      //                                     GlobalFontStyle.productDetailsFontStyle(
      //                                         context),
      //                                     heading:"${StringConstraint.quantity}:"),
      //
      //
      //                               ],
      //                             ),
      //
      //                           ],
      //                         ),
      //                         /// Product Description
      //
      //                         buildColumn(
      //                             size: size,
      //                             text:"ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss",
      //                             // "${widget.showProductListData![widget.index!].products![widget.Subindex!].description.toString()}",
      //
      //                           textStyle:
      //                             GlobalFontStyle.productDetailsFontStyle(
      //                                 context),
      //                             heading:"${StringConstraint.description} :",),
      //
      //
      //
      //
      //
      //
      //                       ],
      //                     ),
      //                     // SizedBox(
      //                     //   width: size.width * 0.07,
      //                     // ),
      //
      //
      //                   ],
      //                 ),
      //
      //
      //
      //               ],
      //             ),
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      Scaffold(
        // bottomNavigationBar: CustomBottomNaveMenu(index: 0),
        body: Column(
          children: [
            AppBarWidget(
              icon: Icons.arrow_back,
              appName: StringConstraint.productDetails,
              onTap: () => AppUtils.nextScreenBackRemove(context, FarmerSeeAllProduct()),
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
                              widget.showProductListData![widget.index!].image.toString(),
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
                              /// Farmer Name
                              buildColumn(
                                  size: size,
                                  text:  widget.showProductListData![widget.index!].name.toString(),
                                  // productData.farmerInformation!.name
                                  textStyle:
                                  GlobalFontStyle.productDetailsFontStyle(
                                      context),
                                  heading: "Category:"),
                              buildColumn(
                                  size: size,
                                  text: widget.showProductListData![widget.index!].products![widget.Subindex!].name.toString(),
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
                                              "${widget.showProductListData![widget.index!].products![widget.Subindex!].amount.toString()}",                                          textStyle:
                                          GlobalFontStyle.productDetailsFontStyle(
                                              context),
                                          heading:"${StringConstraint.price}:"),

                                      /// Product Quantity
                                      buildColumn(
                                          size: size,
                                          text:
                                          "${widget.showProductListData![widget.index!].products![widget.Subindex!].quantity.toString()}"
                                                                                  "${widget.showProductListData![widget.index!].products![widget.Subindex!].unit.toString()}",                                          textStyle:
                                          GlobalFontStyle.productDetailsFontStyle(
                                              context),
                                          heading:"${StringConstraint.quantity}:"),

                                    ],
                                  ),
                                ],
                              ),


                            ],
                          ),
                          // SizedBox(
                          //   width: size.width * 0.07,
                          // ),


                        ],
                      ),

                      /// Add To Cart
                      SizedBox(height: size.height * 0.007),

                      const Divider(color: ColorConstraint.appDivider),

                      /// Product Description

                      Text(
                        "${StringConstraint.description} :",
                        style: GlobalFontStyle.productTitleFontStyle(context),
                      ),

                      ExpandableText(
                        "${widget.showProductListData![widget.index!].products![widget.Subindex!].description.toString()}",
                        collapseText: 'See Less',
                        maxLines: 3, expandText: '',
                      ),

                      const Divider(color: ColorConstraint.appDivider),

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
