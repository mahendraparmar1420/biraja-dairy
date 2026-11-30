
import 'package:flutter/cupertino.dart';

import 'cart_model.dart';

class Carts extends ChangeNotifier {

  List<CartModel> cartmodel = [];

  Map<String, CartModel> itemsdata = {};

  Map<String, CartModel> get items {
    return {...itemsdata};
  }

  int get itemCount {
    return itemsdata.length;

  }

  int get totalAmount {
    var total = 0;
    itemsdata
        .forEach((key, cart) => total += cart.price! * cart.quantity!.toInt());
    return total;
  }

  void addItem(String title, int price ,String id ,String itemid, String name, String imagepath, String productQty, String unit ,String farmerId) {
    notifyListeners();
    if (itemsdata.containsKey(title)) {
      itemsdata.update(p
        title,
            (old) => CartModel(
              imagepath: old.imagepath,
          menuname: old.menuname,
          price: old.price,
          quantity: old.quantity! + 1,
          id: old.id,
          itemid: old.itemid,
              name: old.name,
              productQty: old.productQty,
              unit: old.unit,
              farmerId: old.farmerId
              // productPrice: old.productPrice,

        ),

      );
    } else {
      itemsdata.putIfAbsent(
        title,
            () => CartModel(
              imagepath: imagepath,
          menuname: title,
          price: price,
          quantity: 1,
          id: id,
          itemid: itemid,
              name: name,
              productQty: productQty,
              unit: unit,
              farmerId: farmerId
              // productPrice: productPrice,
        ),
      );
    }
  }

  void removeItem(String title) {
    itemsdata.remove(title);
    notifyListeners();
  }

  void removeSingleItem(String title) {
    if (!itemsdata.containsKey(title)) return;
    if (itemsdata[title]!.quantity! > 1 ) {
      itemsdata.update(
          title,
              (old) => CartModel(
                  imagepath: old.imagepath,
                menuname: old.menuname,
            price: old.price,
            quantity: old.quantity! - 1,
            id: old.id,
                name: old.name,
                productQty: old.productQty,
                unit: old.unit,
                  farmerId: old.farmerId
          ));
    } else {
      itemsdata.remove(title);
    }
  }
}

class StringChanges extends ChangeNotifier{
  String value = "";
  void changeString(String my){
    value = my;
    notifyListeners();
  }
}