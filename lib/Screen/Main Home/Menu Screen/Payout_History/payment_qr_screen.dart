///File name : payment_qr_screen.dart
///Developer: Parmar Mahendra
///Date: 8th June 2023
///Purpose : Qr screen for user

import 'dart:convert';
import 'dart:typed_data';

import 'package:easy_upi_payment/easy_upi_payment.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Payout_History/Api/paymentInfo_response.dart';
import 'package:milk_basket/Utils/bottombar_screen.dart';
import 'package:share/share.dart';
import '../../../../Constraint/color_constraint.dart';
import '../../../../Constraint/font_style_fix.dart';
import '../../../../Constraint/string_constraint.dart';
import '../../../../Utils/app_bar_widget.dart';
import '../../../../Utils/app_utils.dart';
import '../../../../Utils/custom_loader.dart';
import '../../../../Utils/globalButton.dart';
import '../../../Farmer Screen/Order Screen/Api/bloc/order_status_bloc.dart';
import '../../../Farmer Screen/Order Screen/Api/entity/order_status_request.dart';
import '../../Cart Screen/Api/bloc/order_user_status_bloc.dart';
import '../../Cart Screen/Api/entity/order_user_status_request.dart';
import '../../Home Screen/Order Create/Api/orderCreate_bloc.dart';
import '../../Home Screen/Order Create/Api/orderCreate_request.dart';
import '../../Home Screen/Order Create/Api/orderCreate_response.dart';
import '../../Home Screen/home_screen.dart';
import 'Api/paymentInfo_bloc.dart';

class PaymentQr extends StatefulWidget{
  final addressid;
  const PaymentQr({Key? key, this.addressid}) : super(key: key);

  @override
  State<PaymentQr> createState() => _PaymentQrState();
}

class _PaymentQrState extends State<PaymentQr> {


  PaymentDetailBloc paymentDetailBloc = PaymentDetailBloc();
  PaymentDetailData paymentDetailData = PaymentDetailData();


  OrderCreateBloc orderCreateBloc = OrderCreateBloc();
  OrderCreateRequest orderCreateRequest = OrderCreateRequest();

  List<ProductList> productList = [];

  OrderUserStatusBloc orderUserStatusBloc = OrderUserStatusBloc();
  OrderUserStatusRequest orderUserStatusRequest = OrderUserStatusRequest();

  OrderCreateMessage orderCreateMessage = OrderCreateMessage();

  /// Order Create Listener

  listenForOrderCreate() {
    print("S1");
    orderCreateBloc.orderCreateState.listen((value) async {
      print("S2");
      if (value.isCompleted()) {

        orderCreateMessage.id = value.data!.data!.message!.id;
        // value.data!.data!.message!.message.toString().showToast(context);
        orderUserStatusRequest.id =  orderCreateMessage.id.toString();
        orderUserStatusRequest.date_time ="${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day} ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second} ";
        orderUserStatusRequest.order_status ="Pending";
        orderUserStatusRequest.shipping_status = "Pending";
        orderUserStatusBloc.oderUserStatus(orderUserStatusRequest: orderUserStatusRequest);
        print("OrderUpdateRequestData---->${orderUserStatusRequest.toJson()}");
        listenForOrderStatus();
       /* setState(() {
          // indicator = false;
        });*/
      }
      if (value.isError()) {
        StringConstraint.somethingWrong2.showToast(context);
        setState(() {
          // indicator = false;
        });
      }
    });
  }

  /// order status
  listenForOrderStatus() {
    orderUserStatusBloc.orderUserStatusState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          // setState(() {
          //   // indicator = false;
          // });
          "${value.data!.data!.message}".showToast(context);
        } else {
          value.data!.data!.message.toString().showToast(context);
          setState(() {
            // indicator = false;
          });
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong2.showToast(context);
        setState(() {
          // indicator = false;
        });
      }
    });
  }

  getData({updateStatus, orderStatus, orderId}) {
    orderUserStatusRequest.shipping_status = updateStatus;
    orderUserStatusRequest.date_time =
    "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day} ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second} ";

    orderUserStatusRequest.order_status = orderStatus;
    orderUserStatusRequest.id = orderId;
  }









  viewFarmerInfoListen() {
    print("paaaaaaa=========${paymentDetailData.toJson()}");
    paymentDetailBloc.paymentDetailState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.name!.isNotEmpty) {
          paymentDetailData = value.data!.data!;
          // paymentDetailData.id = 1;
          }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }});
  }



  /// Stream Builder
  Widget _allShowProductMain(Size size) => StreamBuilder(
      stream: paymentDetailBloc.paymentDetailState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return  SizedBox(
              height: size.height * 0.7,
              child: Center(child: CustomLoader(size: size.width * 0.2)));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(context,size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(context,size);
        }
        return mainWidget(context,size);
      });



  getAll() {
    // farmerInfoRequest.id = carts.cartmodel[0].farmerId;
    //
    // farmerInfoBloc.farmerMe(farmerInfoRequest: farmerInfoRequest);
    paymentDetailBloc.paymentdetail();
    // print("------------------${paymentDetailData.toJson()}");
    // print("------------------${viewFarmerInfoListen.toString()}");
  }

  @override
  void initState() {
    // TODO: implement initState
    getAll();
    viewFarmerInfoListen();
    print("Address id =====================`${widget.addressid}");
  }



  @override
  Widget build(BuildContext context) {
   Size size = MediaQuery.of(context).size;
    return
      WillPopScope(
        onWillPop: () async {
          AppUtils.backScreen(context);
          return false;
        },
        child: Scaffold(body:
        Column(
          children: [
            AppBarWidget(
                icon: Icons.arrow_back,
                appName: StringConstraint.payment,
                onTap: (){
                  AppUtils.backScreen(context);
                }
            ),

          _allShowProductMain(size),

          ],
        ),

        ),
      );
  }

   mainWidget(BuildContext context, Size size) {
     String imageData = paymentDetailData.qrcode ?? "";
     List<int> imageBytes = base64.decode(imageData.split(',')[1]);

     return
       Expanded(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             GestureDetector(
               onTap: (){
                 Share.share(imageBytes.toString());
               },
               child: Container(
                 height: size.height * 0.25,
                 width: size.height * 0.25,
                 decoration: BoxDecoration(
                   shape: BoxShape.circle,
                 ),
                 child: Image.memory(
                   Uint8List.fromList(imageBytes),fit: BoxFit.fitHeight,
                 ),
               ),
             ),
             SizedBox(height: size.height * 0.05,),
             Text(paymentDetailData.name.toString(),style: GlobalFontStyle.productTitleFontStyle(context),),
             SizedBox(height: size.height * 0.01,),
             Text(paymentDetailData.address.toString(),style: GlobalFontStyle.productTitleFontStyle(context),),
             SizedBox(height: size.height * 0.01,),
             Text("Contact: ${paymentDetailData.mobile.toString()}",style: GlobalFontStyle.productTitleFontStyle(context),),
             SizedBox(height: size.height * 0.01,),
             Text(paymentDetailData.email.toString(),style: GlobalFontStyle.productTitleFontStyle(context),),
             SizedBox(height: size.height * 0.06),
             Text(StringConstraint.total + StringConstraint.rs + carts.totalAmount.toString() ,style: GlobalFontStyle.paymentPriceFontStyle(context),),
             SizedBox(height: size.height * 0.06),
             GlobalButton(
               onTap: () async {
                   double totalAmount = double.parse(carts.totalAmount.toString());
                   try
                   {
                     final res = await EasyUpiPaymentPlatform.instance.startPayment(
                       EasyUpiPaymentModel(
                         payeeVpa: 'BIRAJADIARYPRIVATELIMITED@icici',
                         payeeName: 'Biraja Dairy',
                         amount: totalAmount,
                         description: 'Purchase from Biraja Dairy App',
                         transactionId: DateTime.now().millisecondsSinceEpoch.toString(),
                         transactionRefId: DateTime.now().millisecondsSinceEpoch.toString(),
                       ),
                     );
                     print("PaymentCode->${res?.responseCode}");
                     print("FullResponse->${res}");
                     if ( res != null) {

                       orderCreateRequest.addressId = widget.addressid;


                       for (int i = 0; i < carts.items.values.length; i++) {
                         if (carts.cartmodel.isNotEmpty) {
                           productList.add(
                             ProductList(
                               productId: carts.cartmodel[i].itemid,
                               farmerId: carts.cartmodel[i].farmerId,
                               unit: carts.cartmodel[i].unit,
                               amount: carts.cartmodel[i].price,
                               quantity: carts.cartmodel[i].quantity,
                             ),
                           );
                         }
                         print("cart product id  =====>${carts.cartmodel[i].id}");
                       }

                       print("name =====>${productList[0].productId}");
                       print("image =====>${productList[0].farmerId}");
                       print("categories =====>${productList[0].unit}");
                       print("price =====>${productList[0].amount}");
                       // getData({updateStatus, orderStatus, orderId}) {
                       //   orderStatusRequest.shipping_status = updateStatus;
                       //   orderStatusRequest.date_time =
                       //   "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day} ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second} ";
                       //
                       //   orderStatusRequest.order_status = orderStatus;
                       //   orderStatusRequest.id = orderId;
                       //   orderStatusBloc.oderStatus(orderStatusRequest: orderStatusRequest);
                       // }
                       print("getData================================getData${getData().toString()}");

                       orderCreateRequest.productList = productList;
                       orderCreateBloc.createDS(orderCreateRequest: orderCreateRequest);

                       listenForOrderCreate();


                       print("======================== order create${productList[0]}");

                       setState(() {
                       });

                       print("Payment successful");
                       carts.itemsdata.clear();
                       AppUtils.nextScreenBackRemove(context, BottomBarWidget(index: 0,));




                     } else {
                       print("====================Payment failed");
                       print(res?.responseCode);



                     } // Check if res is not null and then check the payment status

                   } catch (e) {
                     // Handle exceptions during payment process
                     var data = e as EasyUpiPaymentException;
                     print("Payment Message: ${data.message.toString()}");
                     print("Payment Detail: ${data.details.toString()}");

                 };

               },
               buttonName: "Payment With",
               color: ColorConstraint.appSecondaryColor,
               width: size.width * 0.6,
               borderWidth: size.height * 0.002,
               fontSize: size.height * 0.1,
             ),

             // GlobalButton(
             //   onTap: () async
             //   {
             //
             //
             //     orderCreateRequest.addressId = widget.addressid;
             //
             //
             //     for (int i = 0; i < carts.items.values.length; i++) {
             //       if (carts.cartmodel.isNotEmpty) {
             //         productList.add(
             //           ProductList(
             //             productId: carts.cartmodel[i].itemid,
             //             farmerId: carts.cartmodel[i].farmerId,
             //             unit: carts.cartmodel[i].unit,
             //             amount: carts.cartmodel[i].price,
             //             quantity: carts.cartmodel[i].quantity,
             //           ),
             //         );
             //       }
             //       print("cart product id  =====>${carts.cartmodel[i].id}");
             //     }
             //
             //     print("name =====>${productList[0].productId}");
             //     print("image =====>${productList[0].farmerId}");
             //     print("categories =====>${productList[0].unit}");
             //     print("price =====>${productList[0].amount}");
             //     // getData({updateStatus, orderStatus, orderId}) {
             //     //   orderStatusRequest.shipping_status = updateStatus;
             //     //   orderStatusRequest.date_time =
             //     //   "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day} ${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second} ";
             //     //
             //     //   orderStatusRequest.order_status = orderStatus;
             //     //   orderStatusRequest.id = orderId;
             //     //   orderStatusBloc.oderStatus(orderStatusRequest: orderStatusRequest);
             //     // }
             //     // print("getData================================getData${getData().toString()}");
             //
             //     orderCreateRequest.productList = productList;
             //     orderCreateBloc.createDS(orderCreateRequest: orderCreateRequest);
             //
             //     listenForOrderCreate();
             //
             //
             //     print("======================== order create${productList[0]}");
             //
             //     setState(() {
             //     });
             //
             //     print("Payment successful");
             //     // carts.itemsdata.clear();
             //     // AppUtils.nextScreenBackRemove(context,HomeScreen());
             //
             //   },
             //   buttonName: "Payment With",
             //   color: ColorConstraint.appSecondaryColor,
             //   width: size.width * 0.6,
             //   borderWidth: size.height * 0.002,
             //   fontSize: size.height * 0.1,
             // ),
           ],
         ),
       );

  }
}
