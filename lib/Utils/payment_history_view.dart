import 'package:flutter/material.dart';

import '../Constraint/color_constraint.dart';
import '../Constraint/font_style_fix.dart';
import '../Constraint/string_constraint.dart';

class PaymentHistoryView extends StatelessWidget {
  const PaymentHistoryView({
    Key? key,
    required this.sellerName,
    required this.dateTime,
    required this.price,
    required this.paymentStatus,
  }) : super(key: key);

  final String sellerName;
  final String price;
  final String dateTime;
  final String paymentStatus;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: size.width * 0.04 ),
          child: Container(
            // height: size.height * 0.132,
            // width: size.width * 0.9,
            margin: EdgeInsets.symmetric(vertical: size.height * 0.009,horizontal:size.width * 0.009),
            padding: EdgeInsets.symmetric(vertical: size.height * 0.015,horizontal:size.width * 0.03),
            decoration: BoxDecoration(
                color: ColorConstraint.appBgCard,
                borderRadius: BorderRadius.circular(size.height * 0.03),
                border: Border.all(color: ColorConstraint.appSecondaryColor)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                        flex: 1 ,
                        child:
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///Farmer Name
                            Text(
                              sellerName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GlobalFontStyle.paymentHistoryTitleFontStyle(
                                  context),
                            ),
                            SizedBox(height: size.height * 0.01),

                            ///Date & Time
                            Text(
                              dateTime,
                              style: GlobalFontStyle.paymentHistoryDescFontStyle(
                                  context),
                            ),
                          ],
                        )),

                    ///Price & Arrow
                    Row(
                      children: [
                        Text(
                          maxLines: 1,
                          StringConstraint.rs + price,
                          overflow: TextOverflow.ellipsis,
                          style: GlobalFontStyle.paymentHistoryTitleFontStyle(
                              context),
                        ),
                        SizedBox(height: size.width * 0.01),
                        const Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: ColorConstraint.appSecondaryColor,
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(height: size.height * 0.01),

                ///Payment Status
                Container(
                  height: size.height * 0.03,
                  width: size.width * 0.42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: paymentStatus == StringConstraint.successful
                          ? ColorConstraint.appSecondaryColor
                          : paymentStatus == StringConstraint.pending
                              ? Colors.yellow.shade700
                              : Colors.red,
                      borderRadius: BorderRadius.circular(size.height * 0.01),
                      border: Border.all(color: ColorConstraint.appBlackColor)),
                  child: Text(
                    "${StringConstraint.payment} $paymentStatus",
                    style: GlobalFontStyle.paymentHistoryStatusFontStyle(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
