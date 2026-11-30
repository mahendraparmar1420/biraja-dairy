///File name : update_Address.dart
///Developer : Parmar Mahendra
///Date : 05-06-2023
///Porpuse : User can Update Address

import 'package:flutter/material.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/city_list_response.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/update_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/state/update_address_state.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/show_All_Address.dart';
import '../../../../Constraint/color_constraint.dart';
import '../../../../Constraint/string_constraint.dart';
import '../../../../Utils/app_bar_widget.dart';
import '../../../../Utils/app_utils.dart';
import '../../../../Utils/custom_loader.dart';
import '../../../../Utils/globalButton.dart';
import '../../../../Utils/globalTextFiled.dart';
import 'API/bloc/city_list_bloc.dart';
import 'API/bloc/update_address_bloc.dart';

class UpdateAddress extends StatefulWidget {
 final String? id;
  final String? houseNo;
  final String? locality;
  final String? landmark;
  final String? pinCode;
  final String? city;
   const UpdateAddress({Key? key,this.id, this.houseNo, this.locality, this.landmark, this.pinCode, this.city,}) : super(key: key);

  @override
  State<UpdateAddress> createState() => _UpdateAddressState();
}

class _UpdateAddressState extends State<UpdateAddress> {
  final _formKey = GlobalKey<FormState>();


  TextEditingController houseAndFlatNoController = TextEditingController();
  TextEditingController localityAndAreaController = TextEditingController();
  TextEditingController landMarkController = TextEditingController();
  TextEditingController postcodeController = TextEditingController();

  UpdateAddressBloc updateAddressBloc = UpdateAddressBloc();
  UpdateAddressRequest updateAddressRequest = UpdateAddressRequest();
  CityListBloc cityListBloc = CityListBloc();
  List<CityResponse> cityList = [];
  CityResponse selectedCity1 = CityResponse();

 /// City Listener
  listenForCity() {
    cityListBloc.cityListState.listen((value) async {
      if (value.isCompleted()) {
        cityList = value.data!.data!;
        if (widget.city.toString() != "") {
          if (cityList.every((element) {
            if (element.name == widget.city.toString()) {
              selectedCity1 = element;
            }
            return true;
          })) {}
        } else {
          selectedCity1 = value.data!.data![0];
        }
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll(){
    cityListBloc.cityListView();
    listenForCity();
  }

  /// Listen Update Address
  listenUpdateAddress() {
    updateAddressBloc.updateAddressState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          value.data!.data!.message!.message!.showToast(context);
          AppUtils.backScreen(context);
          AppUtils.nextScreenReplace(context, const ShowAllAddress());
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

  /// Stream Builder
  Widget _updateAddressMain(Size size,context) => StreamBuilder<UpdateAddressState>(
      stream: updateAddressBloc.updateAddressState,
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
  void initState() {
    // TODO: implement initState
    houseAndFlatNoController.text = widget.houseNo.toString();
    localityAndAreaController.text = widget.locality.toString();
    landMarkController.text =widget.landmark.toString();
    postcodeController.text = widget.pinCode.toString();
    getAll();
    super.initState();
  }

  /// next to next select a editext
  FocusNode houseAndFlatNoFocusNode = FocusNode();
  FocusNode localityAndAreaFocusNode = FocusNode();
  FocusNode landMarkFocusNode = FocusNode();
  FocusNode postcodeFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return _updateAddressMain(size, context);
  }

  /// Main Widget
   mainWidget(BuildContext context, Size size) {
    return Scaffold(
    body: Form(
      key: _formKey,
      child: Column(children: [
        AppBarWidget(
            icon: Icons.arrow_back,
            appName: StringConstraint.updateAddress,
            onTap: () => AppUtils.backScreen(context)),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.03,
                  vertical: size.height * 0.025),
              child: Column(
                children: [
                  /// Edittext for Product Price

                  GlobalTextFiled(
                      controller: houseAndFlatNoController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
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
                      if (value == null || value.isEmpty) {
                        return StringErrorConstraint.entreText;
                      }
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
                      if (value == null || value.isEmpty) {
                        return StringErrorConstraint.entreText;
                      }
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
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      focusNode: postcodeFocusNode,
                      maxLine: 1,
                      autofocus: true,
                      inputType: TextInputType.number,
                      hintName: StringHintConstraint.entrePostCode,
                      titleName: StringConstraint.postCode,
                      textInputAction: TextInputAction.done,
                      textCapitalization: TextCapitalization.sentences,
                      inputFormatters: const []),
                  SizedBox(
                    height: size.height * 0.015,
                  ),

                  /// select city

                  DropdownButtonFormField<CityResponse>(
                    iconSize: size.width * 0.06,
                    isDense: true,
                    value: selectedCity1,
                    hint: const Text(StringHintConstraint.entreCityName),
                    items: cityList.map((CityResponse items) {
                      return DropdownMenuItem(
                        value: items,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Text(items.name.toString()),
                        ),
                      );
                    }).toList(),
                    onChanged: (CityResponse? newValue) {
                      setState(() {
                        selectedCity1 = newValue!;
                      });
                    },
                    dropdownColor: Colors.grey.shade300,
                    validator: (value) {
                      if (value == null || value.name!.isEmpty) {
                        return StringErrorConstraint.categoryError;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      // isDense: true,
                      // isCollapsed: true,
                      // contentPadding: const EdgeInsets.fromLTRB(10, 20, 10, 1),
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
                      //hintStyle: GlobalFontStyle.defaultHintTextStyle(),
                      filled: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ]),
    ),

    /// Button for add Product
    bottomNavigationBar: SizedBox(
      height: size.height * 0.06,
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical : size.height * 0.0,horizontal: size.width*0.09),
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
            }else if(selectedCity1.name == null){
              StringErrorConstraint.selectCityName.showToast(context);

            }
            else{
              /// Update Address Request
              updateAddressRequest.id = widget.id;
              updateAddressRequest.houseNo = houseAndFlatNoController.text;
              updateAddressRequest.locality = localityAndAreaController.text;
              updateAddressRequest.landmark = landMarkController.text;
              updateAddressRequest.pincode = postcodeController.text;
              updateAddressRequest.city = selectedCity1.name;
              updateAddressBloc.updateAddressDs(updateAddressRequest:  updateAddressRequest);
              listenUpdateAddress();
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
  );
  }
}
