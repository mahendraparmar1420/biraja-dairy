import 'package:flutter/cupertino.dart';

class CartModel extends ChangeNotifier {
  final int? price;
  final int? quantity;
  final String? id;
  final String? itemid;
  final String? menuname;
  final String? name;
  final String? imagepath;
  final String? productQty;
  final String? unit;
  final String? farmerId;
  bool? isAdded;

  CartModel(
      {this.menuname,
      this.quantity,
      this.price,
      this.id,
      this.isAdded,
      this.itemid,
      this.name,
      this.imagepath,
      this.productQty,
        this.unit,
        this.farmerId
      });
}
