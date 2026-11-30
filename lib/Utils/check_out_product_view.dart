///File name : check_out_product_view.dart
///Developer name: Jigar Bhakhar
///Date: 5th May 2023
///Purpose : Order Summary list of view
import 'package:flutter/material.dart';

import '../Constraint/font_style_fix.dart';
import '../Constraint/string_constraint.dart';
class CheckOutProductView extends StatelessWidget {
  const CheckOutProductView({
    Key? key,
    required this.img,
    required this.productTitle,
    required this.productDesc,
    required this.productQty,
    required this.productPrice,
  }) : super(key: key);

  final String img;
  final String productTitle;
  final String productDesc;
  final String productQty;
  final String productPrice;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical : size.height * 0.01,horizontal: size.width*0.03),
      child: Padding(
          padding: EdgeInsets.symmetric(vertical : size.height * 0.015,horizontal: size.width*0.04),
          child: Row(
            children: [
              Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      img,
                      height: size.height * 0.14,
                      width: size.width * 0.3,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              SizedBox(width: size.width * 0.02),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productTitle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: GlobalFontStyle.productTitleFontStyle(context),
                    ),
                    SizedBox(height: size.height * 0.009),
                    Text(
                      productDesc,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: GlobalFontStyle.productDescFontStyle(context),
                    ),
                    SizedBox(height: size.height * 0.009),
                    Text(
                      'Qty: $productQty',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: GlobalFontStyle.productQuantityFontStyle(context),
                    ),
                    SizedBox(height: size.height * 0.009),
                    Text(
                      '${StringConstraint.rs} $productPrice/-',
                      style: GlobalFontStyle.productPriceFontStyle(context),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}