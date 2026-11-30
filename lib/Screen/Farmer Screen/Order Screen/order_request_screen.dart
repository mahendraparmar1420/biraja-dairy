import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/shared_prefrence_constraint.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/Api/bloc/order_status_bloc.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/Api/order_farmer_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/order_request/new_order_view_details.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/order_request/ongoging_order_details.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/globalButton.dart';
import 'package:milk_basket/main.dart';

import '../../../Constraint/string_constraint.dart';
import '../../../Utils/CustomFarmerBottomNavMenu.dart';
import '../../../Utils/custom_loader.dart';
import '../FarmerDetails/Api/farmerInfo_bloc.dart';
import '../FarmerDetails/Api/farmerInfo_response.dart';
import '../Profile Screen/farmer_profile_screen.dart';
import 'Api/entity/order_status_request.dart';
import 'Api/entity/order_status_response.dart';
import 'Api/order_farmer_request.dart';
import 'Api/order_farmer_response.dart';
import 'Api/order_farmer_state.dart';
import 'completed_order.dart';

class OrderRequestScreen extends StatefulWidget {

  const OrderRequestScreen({Key? key}) : super(key: key);

  @override
  State<OrderRequestScreen> createState() => _OrderRequestScreenState();
}

class _OrderRequestScreenState extends State<OrderRequestScreen>
    with SingleTickerProviderStateMixin {
  FarmerOrderBloc farmerOrderBloc = FarmerOrderBloc();
  FarmerOrderRequest farmerOrderRequest = FarmerOrderRequest();

  OrderStatusBloc orderStatusBloc = OrderStatusBloc();
  OrderStatusRequest orderStatusRequest = OrderStatusRequest();


  FarmerInfoBloc farmerInfoBloc = FarmerInfoBloc();
  FarmerData farmerdata = FarmerData();

  List<UserDataList> userDataList = [];
  List<StatusData> statusData = [];
  // List<OrderHistoryList> orderHistoryList =[];

  /// View Farmer Product List Listener
  viewFarmerOrderListen() {
    farmerOrderBloc.farmerOrderState.listen((value) async {
      setState(() {});
      if (value.isCompleted()) {
        userDataList = value.data!.data!;
        // orderHistoryList = value.data!.data!;
        if (mounted) {
          setState(() {});
        }
      } else {}

      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// View Order Status List Listener
  viewOrderStatusListen() {
    orderStatusBloc.orderStatusState.listen((value) async {
      setState(() {});

      if (value.isCompleted()) {
        value.data!.data!.message!.message!.showToast(context);
        getAll(_tabController!.index == 0
            ? StringConstraint.pending
            : _tabController!.index == 1
                ? StringConstraint.accept
                : StringConstraint.completed);
        viewFarmerOrderListen();

        if (mounted) {
          setState(() {});
        }
      } else {}

      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll(status) {
    userDataList.clear();
    farmerOrderRequest.status = status;
    farmerOrderBloc.farmerOrder(farmerOrderRequest: farmerOrderRequest);
    viewFarmerOrderListen();
  }

  getData({updateStatus, orderStatus, orderId}) {
    orderStatusRequest.shipping_status = updateStatus;
    orderStatusRequest.date_time =
        "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day} ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second} ";

    orderStatusRequest.order_status = orderStatus;
    orderStatusRequest.id = orderId;
    orderStatusBloc.oderStatus(orderStatusRequest: orderStatusRequest);
    print("orderStatusRequest===========>>>${orderStatusRequest.toJson()}");
    viewOrderStatusListen();
  }

  /// Stream Builder
  Widget _allShowProductMain(Size size) => StreamBuilder<FarmerOrderState>(
      stream: farmerOrderBloc.farmerOrderState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Scaffold(body: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return userDataList.isEmpty? SizedBox(
              height: size.height,
              child: Center(child: Text("No Order!",style: TextStyle(fontSize: size.width * 0.07,color: ColorConstraint.appSecondaryColor),))) : mainWidget(size,context);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(size, context);
        }
        return mainWidget(size, context);
      });

  TabController? _tabController;
  String? dropDownValue1 = StringConstraint.pending;
  String? dropDownValue2 = StringConstraint.accept;
  String? dropDownValue3 = StringConstraint.completed;

  // List of items in our dropdown menu
  var items1 = [
    StringConstraint.pending,
    StringConstraint.accept,
    StringConstraint.completed,
  ];
  var items2 = [
    StringConstraint.accept,
    StringConstraint.completed,
  ];

  @override
  void initState() {
    // TODO: implement initState
    getAll(StringConstraint.pending);
    _tabController = TabController(vsync: this, length: 3, initialIndex: 0);

    _tabController!.addListener(() {
      if (_tabController!.index == 0) {
        getAll(StringConstraint.pending);
        setState(() {});
      }
      if (_tabController!.index == 1) {
        getAll(StringConstraint.accept);

        setState(() {});
      }
      if (_tabController!.index == 2) {
        getAll(StringConstraint.completed);

        setState(() {});
      }
    });
    if (SharedPrefConstraint.qrcode == null || SharedPrefConstraint.qrcode.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showUploadDialog());
    }
    print("QR avilable or not ========> ${SharedPrefConstraint.qrcode }");
    super.initState();
  }

  Future<void> _showUploadDialog() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Upload a QR Code'),
          content: Text('Do you want to upload a QR Code?'),
          actions: <Widget>[
            TextButton(
              child: Text('Yes'),
              onPressed: () async {
                AppUtils.nextScreen(context, ProfileFarmerScreen());
              },
            ),
            TextButton(
              child: Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      // bottomNavigationBar: CustomFarmerBottomNaveMenu(index: 0),
      body: Column(
        children: [
          const AppBarWidget(
            appName: "Order Request",
          ),
          SizedBox(
            height: size.height * 0.05,
            child: TabBar(
              controller: _tabController!,
              labelStyle: GlobalFontStyle.categoryFontStyle(context),
              indicatorWeight: 0.01,
              indicatorSize: TabBarIndicatorSize.label,
              isScrollable: true,
              tabs: [
                ///Pending
                Container(
                  height: size.height * 0.05,
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: size.height * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size.width * 0.02),
                    color: _tabController!.index == 0
                        ? ColorConstraint.appSecondaryColor
                        : Colors.transparent,
                  ),
                  child: Text(
                    "Pending",
                    style: _tabController!.index == 0
                        ? GlobalFontStyle.orderRequestTabBarFontStyle(context)
                        : GlobalFontStyle.similarLightColorFontStyle(context),
                  ),
                ),

                ///Accepted
                Container(
                  height: size.height * 0.05,
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: size.height * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size.width * 0.02),
                    color: _tabController!.index == 1
                        ? ColorConstraint.appSecondaryColor
                        : Colors.transparent,
                  ),
                  child: Text(
                    "Accepted",
                    style: _tabController!.index == 1
                        ? GlobalFontStyle.orderRequestTabBarFontStyle(context)
                        : GlobalFontStyle.similarLightColorFontStyle(context),
                  ),
                ),

                ///Completed
                Container(
                  height: size.height * 0.05,
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: size.height * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(size.width * 0.02),
                    color: _tabController!.index == 2
                        ? ColorConstraint.appSecondaryColor
                        : Colors.transparent,
                  ),
                  child: Text(
                    "Completed",
                    style: _tabController!.index == 2
                        ? GlobalFontStyle.orderRequestTabBarFontStyle(context)
                        : GlobalFontStyle.similarLightColorFontStyle(context),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              child: Padding(
                padding: EdgeInsets.only(top: size.height * 0.02),
                child:  _allShowProductMain(size),
              ),
            ),
          ),
        ],
      ),
    );
  }

  mainWidget(Size size, BuildContext context) {
    return TabBarView(
      controller: _tabController,
      children: [
        SizedBox(
          height: size.height,
          width: size.width,

          ///Pending oder Screen
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.only(top: size.height * 0.005),
            itemCount: userDataList.length,
            itemBuilder: (context, index) {
              return userDataList[index].orderHistory!.isEmpty ? SizedBox.shrink() :
                Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.04,
                      vertical: size.height * 0.01),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: size.height * 0.07,
                            width: size.width * 0.15,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: ColorConstraint.appBgCard,
                                border: Border.all(
                                    color: ColorConstraint
                                        .appSecondaryColor)),
                            child: Text(
                              userDataList[index]
                                  .orderHistory![0]
                                  .userName![0]
                                  .toString(),
                              style: GlobalFontStyle
                                  .productFirstLetterFontStyle(
                                  context),
                            ),
                          ),
                          SizedBox(width: size.width * 0.02),
                          Flexible(
                              child: Padding(
                                padding: EdgeInsets.only(
                                    top: size.height * 0.005),
                                child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          Flexible(
                                              child: Text(
                                                userDataList[index]
                                                    .orderHistory![0]
                                                    .userName
                                                    .toString(),
                                                style: GlobalFontStyle
                                                    .productQuantityFontStyle(
                                                    context),
                                                overflow:
                                                TextOverflow.ellipsis,
                                              )),
                                          Text(
                                            "Order Id :${userDataList[index].uniqueId.toString()}",
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                          height: size.height * 0.01),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          Text(
                                            // (userDataList[index].shippingStatus != null &&
                                            //     userDataList[index].shippingStatus!.isNotEmpty &&
                                            //     userDataList[index].shippingStatus![0].dateTime != null) ?
                                            // userDataList[index].shippingStatus![0].dateTime.toString() :
                                            // (userDataList[index].shippingDate != null ?
                                            userDataList[index].shippingStatus!.dateTime.toString() ,
                                            // "No date available"
                                            // ),
                                            overflow: TextOverflow.ellipsis,
                                            style: GlobalFontStyle.productDescFontStyle(context),
                                          ),


                                          Text(
                                            "Total : ${StringConstraint.rs} ${userDataList[index].amount.toString()}",
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ],
                                      ),
                                    ]),
                              )),
                        ],
                      ),
                      const Divider(
                        color: ColorConstraint.appDivider,
                      ),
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
                              alignment: Alignment.center,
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
                      ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(top: 0),
                        itemCount: userDataList[index]
                            .orderHistory!
                            .length,
                        itemBuilder: (context, selectedIndex) {
                          return
                            Column(
                              children: [
                                Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          userDataList[index]
                                              .orderHistory![selectedIndex]
                                              .product
                                              .toString(),
                                          overflow: TextOverflow.ellipsis,
                                          style: GlobalFontStyle
                                              .productDescFontStyle(
                                              context),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        // color: Colors.yellow,
                                        // width: size.width * 0.2,
                                        alignment: Alignment.center,
                                        child: Text("${ userDataList[index]
                                            .orderHistory![selectedIndex]
                                            .quantity
                                            .toString()} ${ userDataList[index]
                                            .orderHistory![selectedIndex]
                                            .unit
                                            .toString()}",

                                          overflow: TextOverflow.ellipsis,
                                          style: GlobalFontStyle
                                              .productDescFontStyle(
                                              context),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        // width: size.width * 0.2,
                                        alignment: Alignment.topRight,
                                        child: Text(
                                          '${StringConstraint.rs}${userDataList[index].orderHistory![selectedIndex].amount.toString()}',
                                          overflow: TextOverflow.ellipsis,
                                          style: GlobalFontStyle
                                              .productDescFontStyle(
                                              context),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                        },
                      ),
                      const Divider(
                        color: ColorConstraint.appDivider,
                      ),
                      SizedBox(height: size.height * 0.015),
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: size.height * 0.052,
                            width: size.width * 0.38,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context)
                                      .size
                                      .height *
                                      0.01),
                              color:
                              ColorConstraint.appSecondaryColor,
                            ),
                            child: DropdownButton(
                              elevation: 0,
                              // hint: Center(child: Text("Select option",style: TextStyle(color: Colors.white),)),
                              underline: const SizedBox.shrink(),
                              dropdownColor:
                              ColorConstraint.statusDispatch,
                              isExpanded: true,
                              value: userDataList[index]
                                  .orderStatus
                                  .toString(),
                              icon: Padding(
                                padding: EdgeInsets.only(
                                    right: size.width * 0.015),
                                child: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: ColorConstraint
                                      .appPrimaryColor,
                                ),
                              ),
                              items: items1.map((String items1) {
                                return DropdownMenuItem(
                                  alignment: Alignment.center,
                                  value: items1,
                                  child: Text(items1,
                                      style: GlobalFontStyle
                                          .buttonFontStyle(
                                        context,
                                        size.width * 0.045,
                                      )),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  dropDownValue1 = newValue!;
                                  print(
                                      "new value is i si si${newValue}");
                                  getData(
                                      orderId: userDataList[index]
                                          .id
                                          .toString(),
                                      orderStatus: newValue,
                                      updateStatus: newValue);
                                  viewOrderStatusListen();
                                  print(
                                      "=======================================${userDataList}");
                                });
                              },
                            ),
                          ),

                          /// Pending View Details Order
                          GlobalButton(
                              onTap: () {
                                AppUtils.nextScreen(
                                    context,
                                    NewOrderViewDetails(
                                      userDatalist: userDataList,
                                      index: index,
                                    ));
                              },
                              buttonName: "View Details",
                              height: size.height * 0.04,
                              width: size.width * 0.4,
                              fontSize: size.width * 0.05,
                              color: ColorConstraint
                                  .appSecondaryColor),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(
          height: size.height,
          width: size.width,

          ///Accepted
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.only(top: size.height * 0.005),
            itemCount: userDataList.length,
            itemBuilder: (context, index) {
              return Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.04,
                      vertical: size.height * 0.01),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: size.height * 0.07,
                            width: size.width * 0.15,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: ColorConstraint.appBgCard,
                                border: Border.all(
                                    color: ColorConstraint
                                        .appSecondaryColor)),
                            child: Text(
                              userDataList[index]
                                  .orderHistory![0]
                                  .userName![0]
                                  .toString(),
                              style: GlobalFontStyle
                                  .productFirstLetterFontStyle(
                                  context),
                            ),
                          ),
                          SizedBox(width: size.width * 0.02),
                          Flexible(
                              child: Padding(
                                padding: EdgeInsets.only(
                                    top: size.height * 0.005),
                                child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          Flexible(
                                              child: Text(
                                                userDataList[index]
                                                    .orderHistory![0]
                                                    .userName
                                                    .toString(),
                                                style: GlobalFontStyle
                                                    .productQuantityFontStyle(
                                                    context),
                                                overflow:
                                                TextOverflow.ellipsis,
                                              )),
                                          Text(
                                            "Order Id :${userDataList[index].uniqueId.toString()}",
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                          height: size.height * 0.01),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,
                                        children: [
                                          Text(
                                            userDataList[index]
                                                .shippingStatus!.dateTime
                                                .toString(),
                                            // "${DateTime.now().hour}:${DateTime.now().minute}  ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                          Text(
                                            "Total : ${StringConstraint.rs} ${userDataList[index].amount.toString()}",
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ],
                                      ),
                                    ]),
                              )),
                        ],
                      ),
                      const Divider(
                        color: ColorConstraint.appDivider,
                      ),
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
                              alignment: Alignment.center,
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
                      ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(top: 0),
                        itemCount: userDataList[index]
                            .orderHistory!
                            .length,
                        itemBuilder: (context, selectedIndex) {
                          return
                            Column(
                              children: [
                                Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          userDataList[index]
                                              .orderHistory![selectedIndex]
                                              .product
                                              .toString(),
                                          overflow: TextOverflow.ellipsis,
                                          style: GlobalFontStyle
                                              .productDescFontStyle(
                                              context),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        // color: Colors.yellow,
                                        // width: size.width * 0.2,
                                        alignment: Alignment.center,
                                        child: Text(
                                          "${ userDataList[index]
                                              .orderHistory![selectedIndex]
                                              .quantity
                                              .toString()} ${ userDataList[index]
                                              .orderHistory![selectedIndex]
                                              .unit
                                              .toString()}",

                                          overflow: TextOverflow.ellipsis,
                                          style: GlobalFontStyle
                                              .productDescFontStyle(
                                              context),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        // width: size.width * 0.2,
                                        alignment: Alignment.topRight,
                                        child: Text(
                                          '${StringConstraint.rs}${userDataList[index].orderHistory![selectedIndex].amount.toString()}',
                                          overflow: TextOverflow.ellipsis,
                                          style: GlobalFontStyle
                                              .productDescFontStyle(
                                              context),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                        },
                      ),
                      const Divider(
                        color: ColorConstraint.appDivider,
                      ),
                      SizedBox(height: size.height * 0.015),
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: size.height * 0.052,
                            width: size.width * 0.38,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context)
                                      .size
                                      .height *
                                      0.01),
                              color:
                              ColorConstraint.appSecondaryColor,
                            ),
                            child: DropdownButton(
                              elevation: 0,
                              // hint: Center(child: Text("Select option",style: TextStyle(color: Colors.white),)),
                              underline: const SizedBox.shrink(),
                              dropdownColor:
                              ColorConstraint.statusDispatch,
                              isExpanded: true,
                              value: userDataList[index]
                                  .orderStatus
                                  .toString(),
                              icon: Padding(
                                padding: EdgeInsets.only(
                                    right: size.width * 0.015),
                                child: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: ColorConstraint
                                      .appPrimaryColor,
                                ),
                              ),
                              items: items2.map((String items2) {
                                return DropdownMenuItem(
                                  alignment: Alignment.center,
                                  value: items2,
                                  child: Text(items2,
                                      style: GlobalFontStyle
                                          .buttonFontStyle(
                                        context,
                                        size.width * 0.045,
                                      )),
                                );
                              }).toList(),
                              onChanged: (String? newValue2) {
                                setState(() {
                                  dropDownValue2 = newValue2!;
                                  print(
                                      "new value is i si si${newValue2}");
                                  getData(
                                    orderId: userDataList[index]
                                        .id
                                        .toString(),
                                    orderStatus: newValue2,
                                    updateStatus: newValue2,
                                  );
                                  viewOrderStatusListen();
                                });
                              },
                            ),
                          ),
                          GlobalButton(
                              onTap: () => AppUtils.nextScreen(
                                  context,
                                  OngoingOrderViewDetails(
                                    userDatalist: userDataList,
                                    index: index,
                                  )),
                              buttonName: "View Details",
                              height: size.height * 0.04,
                              width: size.width * 0.35,
                              fontSize: size.width * 0.05,
                              color: ColorConstraint
                                  .appSecondaryColor),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(
          height: size.height,
          width: size.width,

          ///Completed
          child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.only(top: size.height * 0.005),
              itemCount: userDataList.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.01),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: size.height * 0.07,
                              width: size.width * 0.15,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: ColorConstraint.appBgCard,
                                  border: Border.all(
                                      color: ColorConstraint
                                          .appSecondaryColor)),
                              child: Text(
                                userDataList[index]
                                    .orderHistory![0]
                                    .userName![0]
                                    .toString(),
                                style: GlobalFontStyle
                                    .productFirstLetterFontStyle(
                                    context),
                              ),
                            ),
                            SizedBox(width: size.width * 0.02),
                            Flexible(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      top: size.height * 0.005),
                                  child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceBetween,
                                          children: [
                                            Flexible(
                                                child: Text(
                                                  userDataList[index]
                                                      .orderHistory![0]
                                                      .userName
                                                      .toString(),
                                                  style: GlobalFontStyle
                                                      .productQuantityFontStyle(
                                                      context),
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                )),
                                            Text(
                                              "Order Id :${userDataList[index].uniqueId.toString()}",
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: GlobalFontStyle
                                                  .productDescFontStyle(
                                                  context),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                            height: size.height * 0.01),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceBetween,
                                          children: [
                                            Text(
                                              userDataList[index]
                                                  .shippingStatus!.dateTime
                                                  .toString(),
                                              // "${DateTime.now().hour}:${DateTime.now().minute}  ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: GlobalFontStyle
                                                  .productDescFontStyle(
                                                  context),
                                            ),
                                            Text(
                                              "Total : ${StringConstraint.rs} ${userDataList[index].amount.toString()}",
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: GlobalFontStyle
                                                  .productDescFontStyle(
                                                  context),
                                            ),
                                          ],
                                        ),
                                      ]),
                                )),
                          ],
                        ),
                        const Divider(
                          color: ColorConstraint.appDivider,
                        ),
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
                                alignment: Alignment.center,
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
                        ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.only(top: 0),
                          itemCount: userDataList[index]
                              .orderHistory!
                              .length,
                          itemBuilder: (context, selectedIndex) {
                            return
                              Column(
                                children: [
                                  Row(
                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            userDataList[index]
                                                .orderHistory![selectedIndex]
                                                .product
                                                .toString(),
                                            overflow: TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          // color: Colors.yellow,
                                          // width: size.width * 0.2,
                                          alignment: Alignment.center,
                                          child: Text(
                                            "${ userDataList[index]
                                                .orderHistory![selectedIndex]
                                                .quantity
                                                .toString()} ${ userDataList[index]
                                                .orderHistory![selectedIndex]
                                                .unit
                                                .toString()}",

                                            overflow: TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          // width: size.width * 0.2,
                                          alignment: Alignment.topRight,
                                          child: Text(
                                            '${StringConstraint.rs}${userDataList[index].orderHistory![selectedIndex].amount.toString()}',
                                            overflow: TextOverflow.ellipsis,
                                            style: GlobalFontStyle
                                                .productDescFontStyle(
                                                context),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                          },
                        ),
                        const Divider(
                          color: ColorConstraint.appDivider,
                        ),
                        SizedBox(height: size.height * 0.015),
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            GlobalButton(
                                onTap: () {},
                                buttonName:
                                StringConstraint.completed,
                                height: size.height * 0.04,
                                width: size.width * 0.35,
                                fontSize: size.width * 0.05,
                                color: ColorConstraint
                                    .appSecondaryColor),
                            GlobalButton(
                                onTap: () => AppUtils.nextScreen(
                                    context,
                                    CopletedOrderDetalis(
                                      userDatalist: userDataList,
                                      index: index,
                                    )),
                                buttonName: "View Details",
                                height: size.height * 0.04,
                                width: size.width * 0.35,
                                fontSize: size.width * 0.05,
                                color: ColorConstraint
                                    .appSecondaryColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
        ),
      ],
    );
  }
}
