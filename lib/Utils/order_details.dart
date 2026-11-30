///File name : order_details.dart
///Developer name: Parmar Mahendra
///Date: 5th May 2023
///Purpose : Order All details view
import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/order_history/order_history.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/product_screen.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/oder_tracking.dart';
import '../Constraint/font_style_fix.dart';
import '../Constraint/string_constraint.dart';
import '../Screen/Main Home/Menu Screen/order_history/Api/bloc/order_history_list_bloc.dart';
import '../Screen/Main Home/Menu Screen/order_history/Api/entity/order_history_list_response.dart';
import 'app_bar_widget.dart';
import 'globalTextspan.dart';

class OderDetails extends StatelessWidget {
  // final String? farmerId;
  final OrderHistoryData orderHistoryData;
  const OderDetails({
    Key? key,
    required this.orderHistoryData,
    // this.farmerId,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return  WillPopScope(
        onWillPop: () async {
      // AppUtils.nextScreen(context,const OrderHistoryScreen());
          Navigator.pop(context);
      return true;
    },
      child: Scaffold(
        // bottomNavigationBar: CustomBottomNaveMenu(index: 2)
        body: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          AppBarWidget(
            icon: Icons.arrow_back,
            appName: StringConstraint.orderDetails,
            onTap: () {
              AppUtils.backScreen(context);
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.02, horizontal: size.width * 0.03),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  /// Product Details
                  children: [
                    Text(
                      StringConstraint.orderDetails,
                      style: GlobalFontStyle.productPriceFontStyle(context),
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    GlobalTextSpan(
                        boldtext: StringConstraint.uniqueId,
                        simpletext: ' ${orderHistoryData.uniqueId.toString()}'),
                    SizedBox(
                      height: size.height * 0.02,
                    ),

                    GlobalTextSpan(
                        boldtext: StringConstraint.productPurchaseDate,
                        simpletext:
                        orderHistoryData.shippingStatus == null ? " Date Not Avaible Now" :
                            // ' ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'
                        ' ${orderHistoryData.shippingStatus!.dateTime.toString()}',
                        // "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day} ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second} "

                      // "date not availabel"

                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    GlobalTextSpan(
                      boldtext: StringConstraint.namea,
                      simpletext:
                          ' ${orderHistoryData.orderHistory![0].userName.toString()}',
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    GlobalTextSpan(
                      boldtext: StringConstraint.status,
                      simpletext:
                          ' ${orderHistoryData.orderStatus!.isEmpty ? "Pending" :
                          orderHistoryData.orderStatus.toString()}',
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    GlobalTextSpan(
                      boldtext: "Total Amount: ",
                      simpletext: '₹ ${orderHistoryData.amount.toString()}',
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    Text(
                      '${StringConstraint.products}:',
                      style: GlobalFontStyle.productPriceFontStyle(context),
                    ),

                    /// Buy Products
                    ListView.builder(
                      itemCount: orderHistoryData.orderHistory!.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.only(top: size.height * 0.01),
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        var productData = orderHistoryData.orderHistory![index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: size.height * 0.01),
                          child: Container(
                            height: size.height * 0.18,
                            width: size.width * 0.8,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: ColorConstraint.appSecondaryColor)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.01,
                                horizontal: size.width * 0.03,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: AspectRatio(
                                        aspectRatio: 1,
                                        child: Image.network(
                                          orderHistoryData
                                              .orderHistory![index].productImage
                                              .toString(),
                                          fit: BoxFit.fill,
                                        ),
                                      )),
                                  SizedBox(
                                    width: size.width * 0.04,
                                  ),
                                  Flexible(
                                      child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        productData.product.toString(),
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            GlobalFontStyle.productTitleFontStyle(
                                                context),
                                      ),
                                      SizedBox(
                                        height: size.height * 0.01,
                                      ),
                                      Text(
                                        '${StringConstraint.categories}: ${orderHistoryData.orderHistory![index].productCategory.toString()}',
                                        overflow: TextOverflow.ellipsis,
                                        style: GlobalFontStyle
                                            .productQuantityFontStyle(context),
                                      ),
                                      SizedBox(
                                        height: size.height * 0.01,
                                      ),
                                      Text(
                                        '${StringConstraint.productQty}: ${productData.quantity.toString()}',
                                        overflow: TextOverflow.ellipsis,
                                        style: GlobalFontStyle
                                            .productQuantityFontStyle(context),
                                      ),
                                      SizedBox(
                                        height: size.height * 0.01,
                                      ),
                                      Text(
                                        '${StringConstraint.price}: ₹ ${productData.amount.toString()}',
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            GlobalFontStyle.productPriceFontStyle(
                                                context),
                                      )
                                    ],
                                  ))
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    /// Tracking order
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.03,
                          horizontal: size.width * 0.03),
                      child: OrderTracker(
                        status:
                        orderHistoryData.orderStatus == "Pending" ? Status.pending
                            : orderHistoryData.orderStatus == "Accepted" ? Status.accept :
                     Status.completed,
                        activeColor: Colors.green,
                        inActiveColor: Colors.grey[300],
                        headingDateTextStyle:
                            GlobalFontStyle.productDescFontStyle(context),
                        headingTitleStyle:
                            GlobalFontStyle.productPriceFontStyle(context),
                      ),
                    ),
                    SizedBox(
                      height: size.height * 0.01,
                    ),

                    /// Seller Details
                    Text(
                      '${StringConstraint.sellerDetails}:',
                      style: GlobalFontStyle.productTitleFontStyle(context),
                    ),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    Text(
                      '${StringConstraint.name}: ${orderHistoryData.orderHistory![0].farmerName.toString()}',
                      style: GlobalFontStyle.productDescFontStyle(context),
                    ),
                    SizedBox(
                      height: size.height * 0.01,
                    ),
                    Text(
                      '${StringConstraint.emailID}: ${orderHistoryData.orderHistory![0].farmerEmail.toString()}',
                      style: GlobalFontStyle.productDescFontStyle(context),
                    ),
                    SizedBox(
                      height: size.height * 0.03,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
