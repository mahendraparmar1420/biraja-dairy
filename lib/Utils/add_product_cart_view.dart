///File name : add_produvt_cart_view.dart
///Developer: Jigar Bhakhar
///Date: 4th May 2023
///Purpose : add to cart Product view
import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_style_fix.dart';
import '../Utils//globalButton.dart';
class AddProductCartView extends StatelessWidget {
  const AddProductCartView({
    Key? key,
    required this.img,
    required this.productName,
    required this.productDesc,
    required this.productPrice,
    this.itemCount,
    this.removeItem,
    this.addItem,
    this.buyProduct,
    this.appwidget,
    this.deleteProduct,
  }) : super(key: key);
  final String img;
  final String productName;
  final String productDesc;
  final String productPrice;
  final String? itemCount;
  final Widget? appwidget;
  final GestureTapCallback? removeItem;
  final GestureTapCallback? addItem;
  final GestureTapCallback? deleteProduct;
  final GestureTapCallback? buyProduct;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return
      Card(
        margin: EdgeInsets.all(size.height * 0.01),
        elevation: 3.0,
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical : size.height * 0.01,horizontal: size.width*0.04),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(size.height * 0.01),
                    child: Image.network(
                      img,
                      width: size.width * 0.35,
                      height: size.height * 0.18,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding:EdgeInsets.symmetric(vertical : size.height * 0.015,horizontal: size.width*0.04),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          productName,
                          style:
                          GlobalFontStyle.productTitleFontStyle(context),
                        ),
                        SizedBox(height: size.height * 0.008),
                        productDesc.isEmpty?Container(): Text(
                          productDesc,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style:
                          GlobalFontStyle.productDescFontStyle(context),
                        ),
                        productDesc.isEmpty?SizedBox(height: size.height * 0.010):SizedBox(height: size.height * 0.008),
                        Text(
                          productPrice,
                          style:
                          GlobalFontStyle.productPriceFontStyle(context),
                        ),
                        SizedBox(height: size.height * 0.008),
                        Center(child: Container(child: appwidget,)),
                        // Padding(
                        //     padding: EdgeInsets.symmetric(vertical : size.height * 0.01),
                        //     child: GlobalButton(
                        //       onTap: deleteProduct,
                        //       buttonName: "Remove",
                        //       height: size.height * 0.04,
                        //       width: size.width,
                        //       borderWidth: size.height * 0.002,
                        //       fontSize: size.height * 0.02,
                        //       color: ColorConstraint.appSecondaryColor,
                        //       textColor: ColorConstraint.appPrimaryColor,
                        //       borderColor: ColorConstraint.appPrimaryColor,
                        //     )),
                      ],
                    ),
                  ),
                ),
              ],
            ),

          ],
        ));
  }
}