///File name : add_product.dart
///Developer : Parmar Mahendra
///Date : 02-05-2023
///Porpuse : Farmer can Update product

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:milk_basket/Constraint/color_constraint.dart';
import 'package:milk_basket/Constraint/shared_preference.dart';
import 'package:milk_basket/Constraint/shared_prefrence_constraint.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/bloc/update_product_bloc.dart';
import 'package:milk_basket/Utils/app_bar_widget.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import 'package:milk_basket/Utils/globalButton.dart';
import 'package:milk_basket/Utils/globalTextFiled.dart';
import 'package:milk_basket/main.dart';
import 'dart:io';
import '../../../../Constraint/font_style_fix.dart';
import '../../../../Utils/bottomsheet_header.dart';
import '../../../../Utils/custom_loader.dart';
import '../../../../Utils/farmer_bottombar_screen.dart';
import '../../../Farmer Screen/Home Screen/farmer_see_all_product.dart';
import 'Api/Master Product Api/master_Product_bloc.dart';
import 'Api/Master Product Api/master_Product_response.dart';
import 'Api/entity/update_product_request.dart';
import 'Api/state/update_product_state.dart';

class UpdateProduct extends StatefulWidget {
  String? id;
  String? title;
  String? productPrice;
  String? quantity;
  String? description;
  String? unit;
  String? masterProductName;

   UpdateProduct({Key? key,this.id ,this.title,this.productPrice,this.quantity,this.description,this.masterProductName,this.unit}) : super(key: key);

  @override
  State<UpdateProduct> createState() => _UpdateProductState();
}

class _UpdateProductState extends State<UpdateProduct> {


  UpdateProductBloc updateProductBloc = UpdateProductBloc();
  UpdateProductRequest updateProductRequest = UpdateProductRequest();
  List<ProductList> masterProductList = [];
  ProductList productListData1 = ProductList();
  String? unitDropDownValue;
  MasterProductLisBloc masterProductListBloc = MasterProductLisBloc();
  /// Unit list
  List<String> unit = [
    "Kilogram",
    "Gram",
    "Liter",
  ];


  final _formKey = GlobalKey<FormState>();



  TextEditingController titleController = TextEditingController();
  TextEditingController productPriceController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  /// View MasterProduct Listener
  viewAllMasterProductListen() {
    masterProductListBloc.masterProductListState.listen((value) async {
      if (value.isCompleted()) {
        masterProductList = value.data!.data!;
        if (widget.masterProductName.toString() != "") {
          if (masterProductList.every((element) {
            if (element.name == widget.masterProductName.toString()) {
              productListData1 = element;
            }
            return true;
          })) {}
        } else {
          productListData1 = value.data!.data![0];
        }
        setState(() {});
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  getAll(){
    masterProductListBloc.masterProductView();
    viewAllMasterProductListen();
  }






  /// Listen Update Product
  listenProductUpdate() {
    updateProductBloc.updateProductState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data != null) {
          value.data!.data!.message!.message!.showToast(context);
          AppUtils.backScreen(context);
          AppUtils.nextScreenBackRemove(context,   FarmerSeeAllProduct(),);
          // AppUtils.nextScreenReplace(context, const ShowAllAddress());
          // if (mounted) {
          //   setState(() {});
          // }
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
  Widget _updateProductMain(Size size) => StreamBuilder<UpdateProductState>(
      stream: updateProductBloc.updateProductState,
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





  /// For default show a data
  @override
  void initState() {
    print("product id is ${widget.id}");
    titleController.text = widget.title.toString();
    productPriceController.text = widget.productPrice.toString();
    quantityController.text = widget.quantity.toString();
    descriptionController.text = widget.description.toString();
    unitDropDownValue = widget.unit.toString();
    getAll();

    // TODO: implement initState
    super.initState();
  }

  /// for next to next move cursor

  FocusNode titleFocusNode = FocusNode();
  FocusNode productFocusNode = FocusNode();
  FocusNode quantityFocusNode = FocusNode();
  FocusNode descriptionFocusNode = FocusNode();



  // String _selectedValue;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return _updateProductMain(size);
  }


  /// Main Widget
   mainWidget(BuildContext context, Size size) {
    return Scaffold(
    body: Form(
      key: _formKey,
      child: Column(children: [
        AppBarWidget(
            icon: Icons.arrow_back,
            appName: StringConstraint.updateProduct,
            onTap: () => AppUtils.backScreen(context)),
        Expanded(
          child:  SingleChildScrollView(
            child:Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.03, vertical: size.height * 0.025),
              child: Column(
                children: [
                  /// Edittext for Title
                  GlobalTextFiled(
                      // focusNode: titleFocusNode,
                      // nextFocus: productFocusNode,
                      controller: titleController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      maxLine: 1,
                      autofocus: false,
                      inputType: TextInputType.name,
                      hintName: StringHintConstraint.entreTitle,
                      titleName: StringConstraint.title,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: [
                        FilteringTextInputFormatter.deny(RegExp(r'^[0-9]')),
                      ]),
                  /// Edittext for product price
                  GlobalTextFiled(
                      controller: productPriceController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      focusNode: productFocusNode,
                      nextFocus: quantityFocusNode,
                      maxLength: 4,
                      maxLine: 1,
                      autofocus: true,
                      inputType: TextInputType.number,
                      hintName: StringHintConstraint.entrePrice,

                      titleName: StringConstraint.price,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: const []),

                  SizedBox(height: size.height * 0.014,),

                  /// update category data
                  DropdownButtonFormField<ProductList>(
                    iconSize: size.width * 0.06,
                    //style: ProfileConstraint.searchTextStyle(size),
                    isDense: true,
                    value: productListData1,
                    hint: Text(StringConstraint.categories),
                    items:
                    masterProductList.map((ProductList items) {
                      return DropdownMenuItem(
                        value: items,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Text(items.name.toString()),
                        ),
                      );
                    }).toList(),
                    onChanged: (ProductList? newValue) {
                      setState(() {
                        productListData1 = newValue!;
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
                      focusedBorder:  OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3),
                          borderSide: const BorderSide(color: ColorConstraint.appSecondaryColor)
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3),
                          borderSide: const BorderSide(color: Colors.black)
                      ) ,
                      disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3),
                          borderSide: const BorderSide(color: Colors.black)
                      ) ,
                      errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(3),
                          borderSide: const BorderSide(color: Colors.red)
                      ) ,
                      errorMaxLines: 1,
                      //hintStyle: GlobalFontStyle.defaultHintTextStyle(),
                      filled: true,
                    ),
                  ),
                  SizedBox(height: size.height * 0.025,),
                  /// Edittext for Quantity
                  GlobalTextFiled(
                      // focusNode: quantityFocusNode,
                      // nextFocus: descriptionFocusNode,
                      controller: quantityController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      maxLine: 1,
                      autofocus: false,
                      inputType: TextInputType.number,
                      hintName: StringHintConstraint.entreQuantity,
                      titleName: StringConstraint.quantity,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: const []),
                  /// DropdownMenu for select a Unit
                  DropdownButtonFormField(
                    iconSize: size.width * 0.06,
                    //style: ProfileConstraint.searchTextStyle(size),
                    isDense: true,
                    value: unitDropDownValue,
                    hint: const Text(StringConstraint.categories),
                    items: unit.map((String items) {
                      return DropdownMenuItem(
                        value: items,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Text(items),
                        ),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        unitDropDownValue = newValue!;
                        print("==================> ${unitDropDownValue}");
                      });
                    },
                    dropdownColor: Colors.grey.shade300,
                    // validator: (value) {
                    //   return null;
                    // },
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

                  /// Edittext for Description

                  GlobalTextFiled(
                      controller: descriptionController,
                      validate: (value) {
                        if (value == null || value.isEmpty) {
                          return StringErrorConstraint.entreText;
                        }
                        return null;
                      },
                      // focusNode: descriptionFocusNode,
                      maxLine: 4,
                      autofocus: false,
                      inputType: TextInputType.name,
                      hintName: StringHintConstraint.entreDescription,
                      titleName: StringConstraint.description,
                      textInputAction: TextInputAction.done,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: const []),

                ],
              ),
            ),
          ),
        )
      ]),
    ),
    /// Button for update a data
    bottomNavigationBar: Container(
      height: MediaQuery.of(context).size.height * 0.08,
      // color: Colors.yellow,
      child: Padding(
        padding: EdgeInsets.only(
            bottom: size.height * 0.011, left: size.width * 0.15,right: size.width * 0.15),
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
            else if(productListData1 == null){
              StringErrorConstraint.enterProductcategories.showToast(context);
            } else if (quantityController.text.isEmpty) {
              StringErrorConstraint.enterProductqty.showToast(context);
            }else if (descriptionController.text.isEmpty){
              StringErrorConstraint.enterProductdescription.showToast(context);

            }else{
              /// Update Product Request

              updateProductRequest.id = widget.id.toString();
              updateProductRequest.farmer_id = SharedPreference.localStorage.getString(SharedPrefConstraint.mrId);
              updateProductRequest.name = titleController.text;
              updateProductRequest.amount = productPriceController.text;
              updateProductRequest.quantity = quantityController.text;
              updateProductRequest.description = descriptionController.text;
              updateProductRequest.unit = unitDropDownValue.toString();
              updateProductRequest.product_category_id = productListData1.id.toString();
              print("update product Request payload is ${updateProductRequest.toJson()}");
              updateProductBloc.updateProductDs(updateProductRequest: updateProductRequest);
              listenProductUpdate();
            }

          },
          buttonName: "Update",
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
