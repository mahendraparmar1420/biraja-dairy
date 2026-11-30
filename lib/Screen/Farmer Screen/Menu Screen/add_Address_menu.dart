///File name : add_Address.dart
///Developer : Parmar Mahendra
///Date : 02-06-2023
///Porpuse : User can Add Address

import 'package:flutter/material.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Menu%20Screen/show_all_address_menu.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/bloc/add_address_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/bloc/city_list_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/state/add_address_state.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/show_All_Address.dart';
import '../../../../Constraint/color_constraint.dart';
import '../../../../Constraint/string_constraint.dart';
import '../../../../Utils/app_bar_widget.dart';
import '../../../../Utils/app_utils.dart';
import '../../../../Utils/custom_loader.dart';
import '../../../../Utils/globalButton.dart';
import '../../../../Utils/globalTextFiled.dart';
import '../../Main Home/Menu Screen/Address/API/entity/city_list_response.dart';

class AddAddressMenu extends StatefulWidget {
  const AddAddressMenu({Key? key,}) : super(key: key);


  @override
  State<AddAddressMenu> createState() => _AddAddressMenuState();
}

class _AddAddressMenuState extends State<AddAddressMenu> {
  final _formKey = GlobalKey<FormState>();

  AddAddressBloc addAddressBloc = AddAddressBloc();
  AddAddressRequest addAddressRequest = AddAddressRequest();
  CityListBloc cityListBloc = CityListBloc();
  List<CityResponse> cityList = [];
  CityResponse selectedCategoryForCity1 = CityResponse();

  TextEditingController houseAndFlatNoController = TextEditingController();
  TextEditingController localityAndAreaController = TextEditingController();
  TextEditingController landMarkController = TextEditingController();
  TextEditingController postcodeController = TextEditingController();

  /// next to next select a editext
  FocusNode houseAndFlatNoFocusNode = FocusNode();
  FocusNode localityAndAreaFocusNode = FocusNode();
  FocusNode landMarkFocusNode = FocusNode();
  FocusNode postcodeFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    listenAddAddress();
    getAll();
  }

  /// Listen Add Address
  listenAddAddress() {
    addAddressBloc.addAddressState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          value.data!.data!.message!.message!.showToast(context);
          // AppUtils.backScreen(context);
          AppUtils.nextScreenReplace(context, const ShowAllAddressMenu());
          if (mounted) {
            setState(() {});
          }
        } else {
          setState(() {
            value.data!.data!.message!.message!.showToast(context);
          });
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  /// View City Listener
  viewAllCityListen() {
    cityListBloc.cityListState.listen((value) async {
      if (value.isCompleted()) {
        cityList = value.data!.data!;
        selectedCategoryForCity1 = value.data!.data![0];
        if (mounted) {
          setState(() {});
        }
      } else {}
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll(){
    cityListBloc.cityListView();
    viewAllCityListen();
  }

  /// Stream Builder
  Widget _addAddressMain(Size size,context) => StreamBuilder<AddAddressState>(
      stream: addAddressBloc.addAddressState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Scaffold(body: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(context,size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(context,size);
        }
        return mainWidget(context,size);
      });



  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return _addAddressMain(size, context);
  }

  /// main Widget
  mainWidget(BuildContext context, Size size) {
    return Scaffold(
      body: Form(
          key: _formKey,
          child: Column(children: [
            AppBarWidget(
                icon: Icons.arrow_back,
                appName: StringConstraint.addAddress,
                onTap: () => AppUtils.backScreen(context)),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: size.height * 0.025),
                  child: Column(
                    children: [

                      /// House And Flat No.
                      GlobalTextFiled(
                          controller: houseAndFlatNoController,
                          validate: (value) {
                            return null;
                          },
                          focusNode: houseAndFlatNoFocusNode,
                          nextFocus: localityAndAreaFocusNode,
                          maxLine: 1,
                          autofocus: true,
                          inputType: TextInputType.name,
                          hintName: StringHintConstraint.entreHouseFlatNo,
                          titleName: StringConstraint.houseFlatNo,
                          textInputAction: TextInputAction.next,
                          textCapitalization: TextCapitalization.sentences,
                          inputFormatters: const []),

                      /// Edittext for Locality/Area

                      GlobalTextFiled(
                        focusNode: localityAndAreaFocusNode,
                        nextFocus: landMarkFocusNode,
                        controller: localityAndAreaController,
                        validate: (value) {

                          return null;
                        },
                        autofocus: true,
                        inputType: TextInputType.name,
                        hintName: StringHintConstraint.entreLocalityArea,
                        titleName: StringConstraint.localityArea,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.sentences,
                        inputFormatters: const [],
                        maxLine: 1,
                      ),

                      /// Edittext for Address

                      GlobalTextFiled(
                        controller: landMarkController,
                        validate: (value) {
                          return null;
                        },
                        focusNode: landMarkFocusNode,
                        nextFocus: postcodeFocusNode,
                        autofocus: true,
                        inputType: TextInputType.name,
                        hintName: StringHintConstraint.entreAddress,
                        titleName: StringConstraint.titleAddress,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.sentences,
                        inputFormatters: const [],
                        maxLength: 300,
                        isShow: false,
                        maxLine: 1,
                      ),

                      /// Edittext for Post Code

                      GlobalTextFiled(
                        controller: postcodeController,
                        validate: (value) {
                          return null;
                        },

                        focusNode: postcodeFocusNode,
                        maxLength: 6,
                        autofocus: true,
                        inputType: TextInputType.number,
                        hintName: StringHintConstraint.entrePostCode,
                        titleName: StringConstraint.postCode,
                        textInputAction: TextInputAction.done,
                        textCapitalization: TextCapitalization.sentences,
                        inputFormatters:  const [],
                        maxLine: 1,
                      ),
                      SizedBox(
                        height: size.height * 0.015,
                      ),

                      /// select city

                      DropdownButtonFormField<CityResponse>(
                        iconSize: size.width * 0.06,
                        isDense: true,
                        value: selectedCategoryForCity1,
                        hint: const Text(StringHintConstraint.entreCityName),
                        items: cityList.map((CityResponse items) {
                          return DropdownMenuItem<CityResponse>(
                            value: items,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Text(items.name.toString()),
                            ),
                          );
                        }).toList(),
                        onChanged: (CityResponse? newValue) {
                          setState(() {
                            selectedCategoryForCity1 = newValue!;
                          });
                        },
                        dropdownColor: Colors.grey.shade300,
                        validator: (value) {
                          if (value == null) {
                            return StringErrorConstraint.categoryError;
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(3),
                              borderSide: const BorderSide(
                                  color: ColorConstraint.appSecondaryColor)),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(3),
                              borderSide: const BorderSide(color: Colors.black)),
                          disabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(3),
                              borderSide: const BorderSide(color: Colors.black)),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(3),
                              borderSide: const BorderSide(color: Colors.red)),
                          errorMaxLines: 1,
                          filled: true,
                        ),
                      ),



                      SizedBox(height: size.height * 0.09,),

                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.07,
                        child: Padding(
                          padding:EdgeInsets.only(
                              bottom: size.height * 0.011, left: size.width * 0.15,right: size.width * 0.15),
                          child: GlobalButton(
                            onTap: () {
                              if(houseAndFlatNoController.text.isEmpty){
                                StringErrorConstraint.enterYourHouseAndFlatNo.showToast(context);
                              }else if(localityAndAreaController.text.isEmpty){
                                StringErrorConstraint.enterYourLocalityAndArea.showToast(context);
                              }else if(landMarkController.text.isEmpty){
                                StringErrorConstraint.enterLandMark.showToast(context);
                              }else if(postcodeController.text.isEmpty){
                                StringErrorConstraint.enterYourPostcode.showToast(context);
                              }else if(postcodeController.text.length < 6 && postcodeController.text.length > 6){
                                StringErrorConstraint.enterValidPostcode.showToast(context);
                              }else if(selectedCategoryForCity1.name == null){
                                StringErrorConstraint.selectCityName.showToast(context);
                              }
                              else{
                                /// Add Address Request
                                addAddressRequest.houseNo = houseAndFlatNoController.text;
                                addAddressRequest.locality = localityAndAreaController.text;
                                addAddressRequest.landmark = landMarkController.text;
                                addAddressRequest.pincode = postcodeController.text;
                                addAddressRequest.city = selectedCategoryForCity1.name;
                                addAddressBloc.addAddressDs(addAddressRequest: addAddressRequest);
                                listenAddAddress();
                              }
                            },
                            buttonName: StringConstraint.saveAddress,
                            color: ColorConstraint.appSecondaryColor,
                            width: size.width * 0.9,
                            borderWidth: size.height * 0.002,
                            fontSize: size.height * 0.1,
                          ),
                        ),
                      ),


                    ],
                  ),
                ),
              ),
            )
          ])
      ),

      /// Button for add Product

    );
  }

}
