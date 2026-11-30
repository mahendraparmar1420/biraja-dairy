///File name : show_All_Address.dart
///Developer: Parmar Mahendra
///Date: 05-06-2023
///Purpose : show all address which can be define by user

import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/bloc/view_all_address_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/delete_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/view_all_address_response.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/update_Address.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/menu_screen.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/globalButton.dart';
import '../../../../Utils/app_utils.dart';
import '../../../../Utils/custom_loader.dart';
import '../../../Utils/bottombar_screen.dart';
import '../../Main Home/Menu Screen/Address/API/bloc/delete_address_bloc.dart';
import '../../Main Home/Menu Screen/Address/API/state/view_all_address_state.dart';
import 'add_Address_menu.dart';


class ShowAllAddressMenu extends StatefulWidget {
  const ShowAllAddressMenu({Key? key}) : super(key: key);

  @override
  State<ShowAllAddressMenu> createState() => _ShowAllAddressMenuState();
}

class _ShowAllAddressMenuState extends State<ShowAllAddressMenu> {
  ViewAllAddressBloc viewAllAddressBloc = ViewAllAddressBloc();

  DeleteAddressBloc deleteAddressBloc = DeleteAddressBloc();
  DeleteAddressRequest deleteAddressRequest = DeleteAddressRequest();

  List<AllAddressData> addressList = [];



  int? oneValue;
  dynamic selected;

  @override
  void initState() {
    getAll();

    super.initState();
  }


  /// View Address Listener
  viewAllAddressListen() {
    viewAllAddressBloc.viewAllAddressState.listen((value) async {
      if (value.isCompleted()) {
        addressList = value.data!.data!;
        if (mounted) {
          setState(() {});
        }
      } else {}

      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// Remove Address Listener
  removeAddressListen() {
    deleteAddressBloc.deleteAddressState.listen((value) async {
      if (value.isCompleted()) {
        if (mounted) {
          value.data!.data!.message!.message?.showToast(context);

          setState(() {});
        }
      } else {}

      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll() {
    viewAllAddressBloc.viewAllAddress();
    viewAllAddressListen();
  }

  /// Stream Builder
  Widget _allAddressMain(Size size) => StreamBuilder<ViewAllAddressState>(
      stream: viewAllAddressBloc.viewAllAddressState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return CustomLoader(size: size.width * 0.2);
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return addressList.isEmpty? SizedBox(
              height: size.height * 0.7,
              child: Center(child: Text("Please Add Address!",style: TextStyle(fontSize: size.width * 0.07,color: ColorConstraint.appSecondaryColor),))) : addressMainWidget(size);
        }
        if (snapshot.data?.isError() ?? false) {
          return addressMainWidget(size);
        }
        return addressMainWidget(size);
      });


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return  WillPopScope(
      onWillPop: () async {
        // AppUtils.backScreen(context);
        // AppUtils.nextScreenBackRemove(context, MenuScreen());
        Navigator.of(context, rootNavigator: true)
            .pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) {
              return  BottomBarWidget(index: 2,);
            },
          ),
              (_) => false, );
        return false;
      },
      child: Scaffold(
        body: Column(children: [
          AppBarWidget(
              icon: Icons.arrow_back,
              appName: StringConstraint.showAllAddress,
              onTap: () {
                Navigator.of(context, rootNavigator: true)
                    .pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return  BottomBarWidget(index: 2,);
                    },
                  ),
                      (_) => false, );
                },
          ),
          Expanded(
              child: SingleChildScrollView(
                child: Column(children: [
                  /// Address list
                  _allAddressMain(size),

                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.03, vertical: size.height * 0.008),
                    child: GlobalButton(
                      onTap: () {
                        AppUtils.nextScreen(context, const AddAddressMenu());
                      },
                      buttonName: StringConstraint.addAddress,
                      color: ColorConstraint.appSecondaryColor,
                      fontSize: size.height * 0.025,
                      height: size.height * 0.06,
                      width: size.width * 1,
                    ),
                  )
                ]),
              ))
        ]),
      ),
    );
  }


  /// Main widget
  addressMainWidget(Size size) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: addressList.length,
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) => Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            // color: Colors.blue,
            border: Border.all(color: ColorConstraint.appSecondaryColor)),
        // height: size.height * 0.16,
        margin: EdgeInsets.symmetric(
          horizontal: size.width * 0.04,
          vertical: size.height * 0.007,
        ),
        // color: Colors.red,
        child: Row(
          children: [
            Expanded(
              child: Container(
                // color: Colors.blue,
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.02,
                  vertical: size.height * 0.01,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${addressList[index].houseNoFlatNo}, '
                        '${addressList[index].localityArea}, '
                        '${addressList[index].landmark}, '
                        '${addressList[index].pincode}, '
                        '${addressList[index].city} '),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      AppUtils.nextScreen(
                          context,
                          UpdateAddress(
                            id: addressList[index].id.toString(),
                            houseNo:
                            addressList[index].houseNoFlatNo.toString(),
                            locality:
                            addressList[index].localityArea.toString(),
                            landmark: addressList[index].landmark.toString(),
                            pinCode: addressList[index].pincode.toString(),
                            city: addressList[index].city.toString(),
                          ));
                    },
                    child: Icon(
                      Icons.edit,
                      size: size.height * 0.035,
                    ),
                  ),
                  SizedBox(
                    height: size.height * 0.01,
                  ),
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return

                            AlertDialog(
                              title: Center(child: Text("Confirmation")),
                              contentPadding: EdgeInsets.all(15),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text("Are you sure you want to Delete Address?"),
                                ],
                              ),
                              actions: <Widget>[
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        AppUtils.backScreen(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        primary: Colors.white, // Button color
                                        onPrimary: Colors.black, // Text color
                                        side: BorderSide(color: Colors.black), // Border color
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20), // Rounded shape
                                        ),
                                        minimumSize: Size(85, 0), // Decrease button width
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        child: const Text("No"),
                                      ),
                                    ),
                                    SizedBox(width: size.width * 0.1),
                                    ElevatedButton(
                                      onPressed: () {
                                        deleteAddressRequest.id =
                                            addressList[index].id.toString();
                                        deleteAddressBloc.deleteAddressDs(
                                            deleteAddressRequest:
                                            deleteAddressRequest);
                                        removeAddressListen();
                                        addressList.removeAt(index);
                                        setState(() {});
                                        Navigator.of(context).pop();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        primary: Colors.red, // Button color
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20), // Rounded shape
                                        ),
                                        minimumSize: Size(85, 0), // Decrease button width
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        child: const Text("Yes"),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: size.height * 0.015),
                              ],
                            );
                        },
                      );
                    },
                    child: Icon(Icons.delete, size: size.height * 0.035),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
