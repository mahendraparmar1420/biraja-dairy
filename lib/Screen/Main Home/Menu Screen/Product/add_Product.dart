///File name : add_product.dart
///Developer : Parmar Mahendra
///Date : 31-05-2023
///Porpuse : Farmer can Add product

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/order_request_screen.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_response.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/bloc/add_product_bloc.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/entity/add_product_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/state/add_product_state.dart';
import '../../../../Constraint/color_constraint.dart';
import '../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../Constraint/string_constraint.dart';
import '../../../../Utils/CustomFarmerBottomNavMenu.dart';
import '../../../../Utils/app_bar_widget.dart';
import '../../../../Utils/app_utils.dart';
import '../../../../Utils/custom_loader.dart';
import '../../../../Utils/farmer_bottombar_screen.dart';
import '../../../../Utils/globalButton.dart';
import '../../../../Utils/globalTextFiled.dart';
import '../../../../main.dart';
import '../../../Farmer Screen/Home Screen/farmer_see_all_product.dart';
import 'Api/Master Product Api/master_Product_bloc.dart';
import 'Api/Master Product Api/master_Product_response.dart';
import 'Api/bloc/unit_bloc.dart';
import 'Api/entity/unit_request.dart';
import 'Api/entity/unit_response.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({Key? key}) : super(key: key);

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final _formKey = GlobalKey<FormState>();

  String? selectedProductHint = StringConstraint.categories;

  AddProductBloc addProductBloc = AddProductBloc();
  AddProductRequest addProductRequest = AddProductRequest();
  AddAddressResponse addAddressResponse = AddAddressResponse();
  MasterProductLisBloc masterProductListBloc = MasterProductLisBloc();

  UnitBloc unitBloc = UnitBloc();
  UnitRequest unitRequest = UnitRequest();
  // UnitResponse unitResponse = UnitResponse();

  List<String> unitResponse = [];

  String? dropDownValue;
  String? unitDropDownValue;
  List<ProductList> masterProductList = [];
  ProductList productListData1 = ProductList();

  /// Unit list
  List<String> unit = [
    "Kilogram",
    "Gram",
    "Liter",
  ];

  TextEditingController titleController = TextEditingController();
  TextEditingController productPriceController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  String? selectedValue;


  /// View MasterProduct Listener
    viewAllUnitListen() {
    unitBloc.unitState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          setState(() {
            unitResponse = value.data!.data!;
          });
          print("product list Data is ${UnitResponse}");
        } else {}
      }
      if (value.isError()) {
        // AppUtils.instance.popScreen(context);
        StringConstraint.somethingWrong2.showToast(context);
      }
    });
  }



  /// View MasterProduct Listener
  viewAllMasterProductListen() {
    masterProductListBloc.masterProductListState.listen((value) async {
      if (value.isCompleted()) {
        masterProductList = value.data!.data!;
        productListData1 = value.data!.data![0];
        // if (mounted) {
        //   setState(() {});
        // }
      } else {}
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll(){
    masterProductListBloc.masterProductView();
    viewAllMasterProductListen();
  }


  /// next to next select a editext

  FocusNode titleFocusNode = FocusNode();
  FocusNode productFocusNode = FocusNode();
  FocusNode quantityFocusNode = FocusNode();
  FocusNode descriptionFocusNode = FocusNode();

  final _scrollController = ScrollController();

  @override
  void initState() {
    print("++++++++++++++ ${unitDropDownValue}");

    getAll();
    // TODO: implement initState
    super.initState();
  }

  /// Add Product Listener
  listenAddProduct() {
    addProductBloc.addProductState.listen((value) async {
      if (value.isCompleted()) {
        value.data!.data!.message!.message!.showToast(context);
        // AppUtils.nextScreenBackRemove(context,const BottomBarFarmerWidget(index: 2,));
        Navigator.of(context, rootNavigator: true)
            .pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) {
              return   BottomBarFarmerWidget(index: 2,);
            },
          ),
              (_) => false, );
        // AppUtils.nextScreen(context, const FarmerSeeAllProduct());
        // if (mounted) {
        //   setState(() {});
        // }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }


  Widget _addProductMain(Size size, context) => StreamBuilder<AddProductState>(
      stream: addProductBloc.addProductState,
      builder: (context, snapshot) {
        if (snapshot.data?.isLoading() ?? false) {
          return Scaffold(body: CustomLoader(size: size.width * 0.2));
        }
        if (snapshot.data?.isCompleted() ?? false) {
          return mainWidget(context, size);
        }
        if (snapshot.data?.isError() ?? false) {
          return mainWidget(context, size);
        }
        return mainWidget(context, size);
      });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return _addProductMain(size, context);
  }

  /// Main Widget
  mainWidget(BuildContext context, Size size) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Form(
        key: _formKey,
        child: Column(children: [
          const AppBarWidget(
            appName: StringConstraint.productAdd,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.03,
                  vertical: size.height * 0.025),
              child: SingleChildScrollView(
                controller: _scrollController,
                reverse: false,
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    /// Edittext for Title
                    GlobalTextFiled(
                        focusNode: titleFocusNode,
                        nextFocus: productFocusNode,
                        controller: titleController,
                        validate: (value) {
                          return null;
                        },
                        maxLine: 1,
                        autofocus: false,
                        inputType: TextInputType.name,
                        hintName: StringHintConstraint.entreTitle,
                        titleName: StringConstraint.title,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.none,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'^[0-9]')),
                        ]),

                    /// Edittext for Product Price

                    GlobalTextFiled(
                        controller: productPriceController,
                        validate: (value) {
                          return null;
                        },
                        focusNode: productFocusNode,
                        nextFocus: quantityFocusNode,
                        maxLength: 4,
                        maxLine: 1,
                        autofocus: false,
                        inputType: TextInputType.number,
                        hintName: StringHintConstraint.entrePrice,
                        titleName: StringConstraint.price,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.none,
                        inputFormatters: const []),
                    SizedBox(
                      height: size.height * 0.014,
                    ),

                    /// DropdownMenu for select a category

            DropdownButtonFormField<ProductList>(
            iconSize: size.width * 0.06,
                isDense: true,
                value: null,
                hint: Text(selectedProductHint.toString()), // Use the dynamic text
                items: masterProductList.map((ProductList items) {
                  return DropdownMenuItem<ProductList>(
                    value: items,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10.0),
                      child: Text(items.name.toString()),
                    ),
                  );
                }).toList(),
                onChanged: (ProductList? newValue) {
                  selectedProductHint = newValue!.name.toString(); // Update text when an item is selected
                  productListData1 = newValue;
                  unitBloc.unitDs(productListData1.id!);
                  viewAllUnitListen();

                 /* setState(() {
                    productListData1 = newValue;
                    unitRequest.id = productListData1.id;
                   *//* print("unitRequestid=================${unitRequest.id}");
                    print("unitRequestid=================${unitRequest.id}");
                    print("unitRequestid=================${unitRequest.toJson()}");*//*

                  });*/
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

                    SizedBox(
                      height: size.height * 0.025,
                    ),

                    /// Edittext for Quantiyt

                    GlobalTextFiled(
                        focusNode: quantityFocusNode,
                        nextFocus: descriptionFocusNode,
                        controller: quantityController,
                        validate: (value) {
                          return null;
                        },
                        maxLength: 4,
                        maxLine: 1,
                        autofocus: false,
                        inputType: TextInputType.number,
                        hintName: StringHintConstraint.entreQuantity,
                        titleName: StringConstraint.quantity,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.characters,
                        inputFormatters: const []),

                    /// DropdownMenu for select a Unit
                    DropdownButtonFormField<String>(
                      iconSize: size.width * 0.06,
                      //style: ProfileConstraint.searchTextStyle(size),
                      isDense: true,
                      value: unitDropDownValue,
                      hint: const Text("Type"),
                      items: unitResponse.map((String items) {
                        return DropdownMenuItem<String>(
                          value: items,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Text(items.toString()),
                          ),
                        );
                      }).toList(),

                      onChanged: (String? newValue) {

                        setState(() {
                          unitDropDownValue = newValue!;
                          print("==================> ${unitDropDownValue}");
                        });
                      },
                      dropdownColor: Colors.grey.shade300,
                      validator: (value) {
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

                    /// Edittext for Descript ion

                    GlobalTextFiled(
                        controller: descriptionController,
                        validate: (value) {
                          return null;
                        },
                        focusNode: descriptionFocusNode,
                        maxLine: 4,
                        autofocus: false,
                        inputType: TextInputType.name,
                        hintName: StringHintConstraint.entreDescription,
                        titleName: StringConstraint.description,
                        textInputAction: TextInputAction.done,
                        textCapitalization: TextCapitalization.none,
                        inputFormatters: const []),

                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.08,
                      child: Padding(
                        padding: EdgeInsets.only(
                            bottom: size.height * 0.011,
                            left: size.width * 0.15,
                            right: size.width * 0.15),
                        child: GlobalButton(
                          onTap: () {
                            if (titleController.text.isEmpty) {
                              StringErrorConstraint.enterProductTitle.showToast(context);
                            } else if (productPriceController.text.isEmpty) {
                              StringErrorConstraint.enterProductprice.showToast(context);
                            }else if (double.tryParse(productPriceController.text )== 0) {
                              StringErrorConstraint.enterProductpriceq.showToast(context);
                            }else if (double.tryParse(quantityController.text )== 0) {
                              StringErrorConstraint.enterProductquantity.showToast(context);
                            }
                            else if (productListData1 == null) {
                              StringErrorConstraint.enterProductcategories.showToast(context);
                            } else if (quantityController.text.isEmpty) {
                              StringErrorConstraint.enterProductqty.showToast(context);
                            } else if (descriptionController.text.isEmpty) {
                              StringErrorConstraint.enterProductdescription
                                  .showToast(context);
                            } else {
                              addProductRequest.farmer_id = SharedPreference.localStorage.getString(SharedPrefConstraint.mrId);
                              addProductRequest.name = titleController.text;
                              addProductRequest.amount = productPriceController.text;
                              addProductRequest.quantity = quantityController.text;
                              addProductRequest.description = descriptionController.text;
                              addProductRequest.product_category_id = productListData1.id.toString();
                              addProductRequest.unit = unitDropDownValue.toString();
                              print("++++++++++++++ ${unitDropDownValue}");
                              addProductBloc.addProductDs(
                                  addProductRequest: addProductRequest);
                              listenAddProduct();



                              // print(titleController.text);
                              // print(productPriceController.text);
                              // print(dropDownValue);
                              // print(quantityController.text);
                              // print(descriptionController.text);
                              // print(coverPhoto);
                            }
                          },
                          buttonName: "Product",
                          color: ColorConstraint.appSecondaryColor,
                          width: size.width,
                          fontSize: size.height * 0.02,
                        ),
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

      // bottomNavigationBar:CustomFarmerBottomNaveMenu(index: 1),

    );
  }
}
