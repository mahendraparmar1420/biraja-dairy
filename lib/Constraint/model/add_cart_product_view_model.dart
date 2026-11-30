import 'package:flutter/material.dart';

import '../string_constraint.dart';

class AddCartProductViewModel{
  int? id;
  String? productId;
  String? productImages;
  String? productTitle;
  String? productPrice;
  String? productQty;
  ValueNotifier<int>? productUnit;
  String? productDiscount;

  AddCartProductViewModel(
      {required this.id,
        required this.productImages,
        required this.productId,
        required this.productTitle,
        required this.productPrice,
        required this.productQty,
        required this.productUnit,
        this.productDiscount,});

  AddCartProductViewModel.formJson(Map<String, dynamic> json){
    id = json[StringConstraint.id];
    productId = json[StringConstraint.productId];
    productImages = json[StringConstraint.productImage];
    productTitle = json[StringConstraint.productName];
    productPrice = json[StringConstraint.productPrice];
    productQty = json[StringConstraint.productQty];
    productDiscount = json[StringConstraint.productDiscount];
    productUnit = ValueNotifier(json[StringConstraint.productUnit]);
  }

  Map<String, dynamic> toJson(){
    final Map<String,dynamic> data = <String,dynamic>{};
    data[StringConstraint.id] = id;
    data[StringConstraint.productId] = productId;
    data[StringConstraint.productImage] = productImages;
    data[StringConstraint.productName] = productTitle;
    data[StringConstraint.productPrice] = productPrice;
    data[StringConstraint.productQty] = productQty;
    data[StringConstraint.productDiscount] = productDiscount ?? "";
    data[StringConstraint.productUnit] = productUnit?.value;
    return data;
  }

  Map<String, Object?> productUnitMap() {
    final Map<String,dynamic> data = <String,dynamic>{};
    data[StringConstraint.productUnit] = productUnit?.value;
    data[StringConstraint.productImage] = productImages;
    data[StringConstraint.productName] = productTitle;
    data[StringConstraint.productPrice] = productPrice;
    data[StringConstraint.productQty] = productQty;
    data[StringConstraint.productDiscount] = productDiscount ?? "";
    data[StringConstraint.productUnit] = productUnit?.value;
    return data;
  }
}