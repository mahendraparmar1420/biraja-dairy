import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/font_style_fix.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/order_history/Api/bloc/order_history_list_bloc.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/order_details.dart';
import '../../../../Utils/custom_loader.dart';
import 'Api/entity/order_history_list_response.dart';
import 'Api/state/order_history_list_state.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({Key? key}) : super(key: key);

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen>
    with SingleTickerProviderStateMixin {
  OrderHistoryListBloc orderHistoryListBloc = OrderHistoryListBloc();
  List<OrderHistoryData> orderHistoryList = [];

  @override
  void initState() {
    getAll();
    super.initState();
  }

  final _scrollController = ScrollController();


  /// View Order History Listener
  viewOrderHistoryListListen() {
    orderHistoryListBloc.orderHistoryListState.listen((value) async {
      print("=================================== value  > ${value}");
      // print("=================================== data  > ${}")
      if (value.isCompleted()) {
        orderHistoryList = value.data!.data!;
        print("=================================== value  > ${value}");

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
    orderHistoryListBloc.orderHistory();
    viewOrderHistoryListListen();
  }

  /// Stream Builder
  Widget _allOrderHistoryListMain(Size size) =>
      StreamBuilder<OrderHistoryListState>(
          stream: orderHistoryListBloc.orderHistoryListState,
          builder: (context, snapshot) {
            if (snapshot.data?.isLoading() ?? false) {
              return SizedBox(
                  height: size.height * 0.7,
                  child: Center(child: CustomLoader(size: size.width * 0.2)));
            }
            if (snapshot.data?.isCompleted() ?? false) {
              return orderHistoryList.isEmpty
                  ? SizedBox(
                      height: size.height * 0.7,
                      child: Center(
                          child: Text(
                        "No Order!",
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
    return
      WillPopScope(
        onWillPop: () async {
      AppUtils.backScreen(context);
      return false;
    },
      child: Scaffold(
        // bottomNavigationBar: CustomBottomNaveMenu(index: 2 ),
        body: Column(
          children: [
            AppBarWidget(
              icon: Icons.arrow_back,
              appName: "Order History",
              onTap: () => AppUtils.backScreen(context),
            ),
             _allOrderHistoryListMain(size),
          ],
        ),
      ),
    );
  }
  

  /// Main Widget
  mainWidget(BuildContext context, Size size) {
    return Expanded(
      child:
      SingleChildScrollView(
        controller: _scrollController,
        reverse: false,
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            ListView.builder(
              padding: const EdgeInsets.all(0),
              shrinkWrap: true,
              itemCount: orderHistoryList.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return
                  orderHistoryList[index].orderHistory!.isEmpty  ? SizedBox.shrink()  :
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.01, horizontal: size.width * 0.04),
                  child: InkWell(
                    onTap: () {
                      AppUtils.nextScreen(context,
                          OderDetails(orderHistoryData: orderHistoryList[index]));
                    },
                    child: Container(
                      width: size.width * 0.9,
                      height: size.height * 0.224,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: ColorConstraint.appSecondaryColor),
                          color: ColorConstraint.appPrimaryColor),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.02,
                            horizontal: size.width * 0.03),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    orderHistoryList[index]
                                        .orderHistory![0]
                                        .farmerName
                                        .toString(),
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        GlobalFontStyle.productTitleFontStyle(context),
                                  ),
                                ),
                                Text(
                                  "Id :${orderHistoryList[index].uniqueId.toString()}",
                                  style: GlobalFontStyle.similarLightColorFontStyle(
                                      context),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: size.height * 0.02,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      StringConstraint.productPurchaseDate,
                                      style: GlobalFontStyle.similarLightColorFontStyle(
                                          context),
                                    ),
                                    SizedBox(
                                      height: size.height * 0.01,
                                    ),
                                    Text(
                                        // "${orderHistoryList[index].shippingStatus![0].dateTime.toString()}",
                                      index >= 0 && index < orderHistoryList.length && orderHistoryList[index].shippingStatus != null
                                          ? "${orderHistoryList[index].shippingStatus!.dateTime.toString()}"
                                          : "No date available", // Display a message if index is out of range or shippingStatus is null or empty
                                      style: GlobalFontStyle.categoryFontStyle(context),
                                    )

                                  ],
                                ),
                                Container(
                                    color: Colors.black45,
                                    width: 2,
                                    height: size.height * 0.07),
                                Column(
                                  children: [
                                    Text(
                                      StringConstraint.total,
                                      style: GlobalFontStyle.similarLightColorFontStyle(
                                          context),
                                    ),
                                    SizedBox(
                                      height: size.height * 0.01,
                                    ),
                                    Text(
                                      '₹ ${orderHistoryList[index].amount.toString()}',
                                      style: GlobalFontStyle.categoryFontStyle(context),
                                    )
                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              height: size.height * 0.02,
                            ),
                            Container(
                              alignment: Alignment.center,
                              height: size.height * 0.035,
                              width: size.width * 0.9,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.black38),
                                  color: getOrderStatusColor(index)),
                              child: Text(
                                'Order '
                                    '${orderHistoryList[index].orderStatus!.isEmpty ? "Pending" : orderHistoryList[index].orderStatus}',
                                style: GlobalFontStyle.paymentHistoryStatusFontStyle(
                                    context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }

  Color getOrderStatusColor(int index) {
    if (orderHistoryList[index].orderStatus == null ||
        orderHistoryList[index].orderStatus!.isEmpty) {
      return ColorConstraint.statusPending;
    } else {
      String? status = orderHistoryList[index].orderStatus;
      // print("Status is ${status}");
      switch (status) {
        case StringConstraint.pending:
          return ColorConstraint.statusPending;
        case StringConstraint.accept:
          return ColorConstraint.statusAccept;
        case StringConstraint.completed:
          return ColorConstraint.statusCompleted;
        default:
          return Colors.white; // You can define a default color here
      }
    }
  }


}
