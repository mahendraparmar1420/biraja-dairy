import 'package:flutter/material.dart';
import 'package:milk_basket/Constraint/model/add_cart_product_view_model.dart';
import 'package:milk_basket/Constraint/shared_preference.dart';
import 'package:milk_basket/Database/DBHelper.dart';
import 'package:shared_preferences/shared_preferences.dart';
class CartViewModel with ChangeNotifier{
  DBHelper dbHelper = DBHelper();
  int _counter = 0;
  int _quantity = 1;
  int get counter => _counter;
  int get quantity => _quantity;
  double _totalPrice = 0.0;
  double get totalPrice => _totalPrice;
  List<AddCartProductViewModel> addCartList = [];
  Future<List<AddCartProductViewModel>> getData() async {
    addCartList = await dbHelper.getCartList();
    notifyListeners();
    return addCartList;
  }
  void _setPrefsItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(SharedPreferenceConstraint.cartItems, _counter);
    prefs.setInt(SharedPreferenceConstraint.itemQuantity, _quantity);
    prefs.setDouble(SharedPreferenceConstraint.totalPrice, _totalPrice);
    notifyListeners();
  }
  void _getPrefsItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _counter = prefs.getInt(SharedPreferenceConstraint.cartItems) ?? 0;
    _quantity = prefs.getInt(SharedPreferenceConstraint.itemQuantity) ?? 1;
    _totalPrice = prefs.getDouble(SharedPreferenceConstraint.totalPrice) ?? 0;
  }
  void addCounter() {
    _counter++;
    _setPrefsItems();
    notifyListeners();
  }
  void removeCounter() {
    _counter--;
    _setPrefsItems();
    notifyListeners();
  }
  int getCounter() {
    _getPrefsItems();
    return _counter;
  }
  void addQuantity(int id) {
    final index = addCartList.indexWhere((element) => element.id == id);
    print('index => $index');
    addCartList[index].productUnit!.value = addCartList[index].productUnit!.value + 1;
    print('Product unit =>>>>> ${addCartList[index].productUnit!.value}');
    _setPrefsItems();
    notifyListeners();
  }
  void deleteQuantity(int id) {
    final index = addCartList.indexWhere((element) => element.id == id);
    print('index => $index');
    final currentQuantity = addCartList[index].productUnit!.value;
    print('Product unit =>>>>> ${currentQuantity}');
    if (currentQuantity <= 0) {
      currentQuantity == 0;
      print('currentQuantity =>>>>> ${currentQuantity}');
    } else {
      addCartList[index].productUnit!.value = currentQuantity - 1;
      print('Product unit =>>>>> ${addCartList[index].productUnit!.value}');
    }
    _setPrefsItems();
    notifyListeners();
  }
  void removeItem(int id) {
    final index = addCartList.indexWhere((element) => element.id == id);
    addCartList.removeAt(index);
    _setPrefsItems();
    notifyListeners();
  }
  int getQuantity(int quantity) {
    _getPrefsItems();
    return _quantity;
  }
  void addTotalPrice(double productPrice) {
    _totalPrice = _totalPrice + productPrice;
    _setPrefsItems();
    notifyListeners();
  }
  void removeTotalPrice(double productPrice) {
    _totalPrice = _totalPrice - productPrice;
    _setPrefsItems();
    notifyListeners();
  }
  double getTotalPrice() {
    _getPrefsItems();
    return _totalPrice;
  }
}