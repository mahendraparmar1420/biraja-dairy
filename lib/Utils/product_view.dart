///File name : product_view.dart
///Developer: Jigar Bhakhar
///Date: 3rd May 2023
///Purpose : product view
import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_style_fix.dart';
import 'globalButton.dart';

class ProductView extends StatefulWidget {
  const ProductView({
    Key? key,
    required this.image,
    required this.productName,
    required this.productQuantity,
    required this.productPrice,
    // required this.itemCount,
    this.removeItem,
    this.addWidget,
    this.addItem,
    this.openPageDetails,
    this.onTap,
    required this.farmerName,
  }) : super(key: key);
  final String image;
  final String productName;
  final String farmerName;
  final String productQuantity;
  final String productPrice;
  // final String itemCount;
  final Widget? addWidget;
  final GestureTapCallback? removeItem;
  final GestureTapCallback? addItem;
  final GestureTapCallback? openPageDetails;
  final GestureTapCallback? onTap;

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return InkWell(
        onTap: widget.openPageDetails,
        child: Container(
          width: size.width * 0.55,

          padding: EdgeInsets.symmetric(
               horizontal: size.width * 0.016),
          decoration: BoxDecoration(
            // color: Colors.red,
              borderRadius: BorderRadius.circular(size.height * 0.03),
              border: Border.all(color: ColorConstraint.appSecondaryColor)),
          child:
          Column(
            children: [
              Padding(
                padding:  EdgeInsets.only(top: size.height * 0.0035),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(size.height * 0.02),
                  child: AspectRatio(
                    aspectRatio: size.width / (size.height / 3.05),
                    child: Image.network(
                      widget.image,
                      fit: BoxFit.cover,
                    ),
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
                      widget.productName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GlobalFontStyle.productTitleFontStyle(context),
                    ),
                    SizedBox(height: size.height * 0.007),
                    Text(
                      widget.productQuantity,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GlobalFontStyle.productQuantityFontStyle(context),
                    ),
                    SizedBox(height: size.height * 0.007),
                    Text(
                      widget.productPrice,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GlobalFontStyle.productPriceFontStyle(context),
                    ),
                SizedBox(height: size.height * 0.007),
                    Text(
                      widget.farmerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GlobalFontStyle.productPriceFontStyle(context),
                    )
                  ],
                ),
              ),
              // SizedBox(height: size.height * 0.009),
              Container(child: widget.addWidget,)
            ],
          ),
        ));
  }
}
