import 'package:flutter/material.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/globalButton.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constraint/color_constraint.dart';
import '../../../../Constraint/font_style_fix.dart';
import '../../../../Constraint/string_constraint.dart';
import '../../../../Utils/buid_row_name&price.dart';
import '../../../Farmer Screen/Order Screen/Api/order_farmer_response.dart';

class NewOrderViewDetails extends StatefulWidget {
  List<UserDataList>? userDatalist = [];
  int? index;


   NewOrderViewDetails({Key? key,this.userDatalist,this.index}) : super(key: key);

  @override
  State<NewOrderViewDetails> createState() => _NewOrderViewDetailsState();
}

class _NewOrderViewDetailsState extends State<NewOrderViewDetails> {





  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  String name = "Dhamecha Devarshi";
  String? dropdownvalue1 = StringConstraint.pending;
  var items1 = [
    StringConstraint.pending,
    StringConstraint.accept,
    StringConstraint.completed,
  ];

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    var address = "${widget.userDatalist![widget.index!].address!.houseNoFlatNo.toString()}"
        ",${widget.userDatalist![widget.index!].address!.localityArea.toString()}"
        ",${widget.userDatalist![widget.index!].address!.landmark.toString()}"
        ",${widget.userDatalist![widget.index!].address!.pincode.toString()}"
        ",${widget.userDatalist![widget.index!].address!.city.toString()}";
    return  WillPopScope(
        onWillPop: () async {
      AppUtils.backScreen(context);
      return false;
    },
      child: Scaffold(
        body: Column(
          children: [
            AppBarWidget(
              icon: Icons.arrow_back,
              appName: "New Order Details",
              onTap: () => AppUtils.backScreen(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.02, vertical: size.height * 0.01),
                  child: Column(
                    children: [
                      Container(
                        height: size.height * 0.09,
                        padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.02,
                            vertical: size.height * 0.01),
                        child: Row(
                          children: [
                            Container(
                              height: size.height * 0.07,
                              width: size.width * 0.15,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: ColorConstraint.appBgCard,
                                  border: Border.all(
                                      color:
                                      ColorConstraint.appSecondaryColor)),
                              child: Text(
                                widget.userDatalist![widget.index!].orderHistory! [0].userName![0].toString(),
                                style:
                                GlobalFontStyle.productFirstLetterFontStyle(
                                    context),
                              ),
                            ),
                            SizedBox(width: size.width * 0.02),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: size.width * 0.3,
                                            child: Text(
                                              // "sssssssssssssssssssssss",
                                              widget.userDatalist![widget.index!].orderHistory! [0].userName.toString(),
                                              style:
                                              GlobalFontStyle.productQuantityFontStyle(
                                                  context),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          // SizedBox(width: size.height * 0.035,),
                                          Text(
                                            "Order id : ${widget.userDatalist![widget.index!].uniqueId}",
                                            overflow: TextOverflow.ellipsis,
                                            style:
                                            GlobalFontStyle.productDescFontStyle1(context),
                                          ),
                                        ],
                                      )),
                                  SizedBox(height: size.height * 0.007),
                                  Text(
                                    // (widget.userDatalist![widget.index!].shippingStatus != null &&
                                    //     widget.userDatalist![widget.index!].shippingStatus!.isNotEmpty &&
                                    //     widget.userDatalist![widget.index!].shippingStatus![0].dateTime != null) ?
                                    // widget.userDatalist![widget.index!].shippingStatus![0].dateTime.toString() :
                                    // (widget.userDatalist![widget.index!].shippingDate != null ?
                                    widget.userDatalist![widget.index!].shippingStatus!.dateTime.toString() ,
                                    // "No date available"
                                  // ),
                                    // widget.userDatalist![widget.index!].shippingStatus! [0].dateTime.toString(),
                                    // "${DateTime.now().hour}:${DateTime.now().minute}  ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                                    overflow: TextOverflow.ellipsis,
                                    style: GlobalFontStyle.productDescFontStyle(
                                        context),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(color: ColorConstraint.appDivider),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.call,
                                    size: size.width * 0.06,
                                  ),
                                  SizedBox(width: size.width * 0.02),
                                  Text(
                                    widget.userDatalist![widget.index!].orderHistory![0].userMobileNo.toString(),
                                    style: GlobalFontStyle.productPriceFontStyle(
                                        context),
                                  ),
                                ],
                              ),
                              GlobalButton(
                                onTap: (){
                                  setState(() {
                                    _makePhoneCall( widget.userDatalist![widget.index!].orderHistory![0].userMobileNo.toString());
                                  });
                                },
                                buttonName: "Call",
                                color: ColorConstraint.appSecondaryColor,
                                height: size.height * 0.037,
                                width: size.width * 0.22,
                              ),
                            ],
                          ),
                          SizedBox(height: size.height * 0.01),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.location_pin,
                                      size: size.width * 0.06,
                                    ),
                                    SizedBox(width: size.width * 0.02),
                                    Expanded(
                                      child: Text(
                                        address,
                                        // "A 407, Novuscode, Safal Pegasus, 100 feet Anand Nagar Main Road, Chinar Bangalows, Prahlad Nagar, Ahmedabad, 360015",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: GlobalFontStyle
                                            .productQuantityFontStyle(context),
                                      ),
                                    ),
                                    SizedBox(width: size.width * 0.03),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      const Divider(color: ColorConstraint.appDivider),
                      Column(
                        children: [
                          Padding(
                            padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.02),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  // width: size.width * 0.49,
                                  child: Text(
                                    'Items',
                                    overflow: TextOverflow.ellipsis,
                                    style: GlobalFontStyle.productDescFontStyle(
                                        context),
                                  ),
                                ),
                                Container(
                                  // width: size.width * 0.2,
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Quantity',
                                    overflow: TextOverflow.ellipsis,
                                    style: GlobalFontStyle.productDescFontStyle(
                                        context),
                                  ),
                                ),
                                Container(
                                  // width: size.width * 0.2,
                                  alignment: Alignment.topRight,
                                  child: Text(
                                    'Price',
                                    overflow: TextOverflow.ellipsis,
                                    style: GlobalFontStyle.productDescFontStyle(
                                        context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: ColorConstraint.appDivider),
                          Card(
                            color: ColorConstraint.appBgCard,
                            child: ListView.builder(
                              shrinkWrap: true,
                              padding: const EdgeInsets.only(top: 0),
                              itemCount:  widget.userDatalist![widget.index!].orderHistory?.length,
                              itemBuilder: (context, selectedIndex) {
                                return Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              widget.userDatalist![widget.index!].orderHistory![selectedIndex].product.toString(),
                                              // orderItem[index],
                                              overflow: TextOverflow.ellipsis,
                                              style:
                                              GlobalFontStyle.productDescFontStyle(
                                                  context),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: size.width * 0.2,
                                              alignment: Alignment.center,
                                              child: Text(
                                                '${widget.userDatalist![widget.index!].orderHistory![selectedIndex].quantity.toString()} ${widget.userDatalist![widget.index!].orderHistory![selectedIndex].unit.toString()}',
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                GlobalFontStyle.productDescFontStyle(
                                                    context),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: size.width * 0.2,
                                              alignment: Alignment.topRight,
                                              child: Text(
                                                '${StringConstraint.rs}${widget.userDatalist![widget.index!].orderHistory![selectedIndex].amount.toString()}',
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                GlobalFontStyle.productDescFontStyle(
                                                    context),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: ColorConstraint.appDivider),
                      Card(
                        margin: EdgeInsets.symmetric(
                            vertical: size.height * 0.01,
                            horizontal: size.width * 0.008),
                        elevation: 3.0,
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                  left: size.width * 0.04,
                                  right: size.width * 0.04),

                              // const Divider(color: ColorConstraint.appDivider),
                            ),
                            RowBuild(name: "Net Payment", price: widget.userDatalist![widget.index!].amount.toString()),
                          ],
                        ),
                      ),
                      SizedBox(height: size.height * 0.05,),
                      GlobalButton(
                          onTap: (){

                          },
                          buttonName: StringConstraint.pending,
                          height: size.height * 0.04,
                          width: size.width * 0.35,
                          fontSize: size.width * 0.05,
                          color: ColorConstraint
                              .appSecondaryColor),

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
}
