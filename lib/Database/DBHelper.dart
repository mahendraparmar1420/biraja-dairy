///File name : DBHelper.dart
///Developer: Jigar Bhakhar
///Date: 8th May 2023
///Purpose : database data store
import 'package:milk_basket/Constraint/model/add_cart_product_view_model.dart';
import 'package:milk_basket/Constraint/string_constraint.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'dart:io' as io;
import 'package:path/path.dart';
class DBHelper {
  static Database? _database;
  ///Table Name
  static const users = 'users';
  Future<Database?> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await initDatabase();
    return null;
  }
  initDatabase() async {
    io.Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, 'cart.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }
  /// creating database table
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE $users(
    ${StringConstraint.id} INTEGER PRIMARY KEY,
    ${StringConstraint.productName} TEXT,
    ${StringConstraint.productQty} TEXT,
    ${StringConstraint.productUnit} INTEGER,
    ${StringConstraint.productPrice} TEXT,
    ${StringConstraint.productImage} TEXT,
    ${StringConstraint.productId} TEXT,
    ${StringConstraint.productDiscount} TEXT
    )
    ''');
  }
  /// inserting data into the table
  Future<AddCartProductViewModel> insert(AddCartProductViewModel addCartProductViewModel) async {
    print('request ::::::::: ${addCartProductViewModel.toJson()}');
    var dbClient = await database;
    await dbClient!.insert(users, addCartProductViewModel.toJson());
    return addCartProductViewModel;
  }
  /// getting all the items in the list from the database
  Future<List<AddCartProductViewModel>> getCartList() async {
    var dbClient = await database;
    final List<Map<String, Object?>> queryResult =
    await dbClient!.query(users);
    return queryResult.map((result) => AddCartProductViewModel.formJson(result)).toList();
  }
  /// updating data into the table
  Future<int> updateQuantity(AddCartProductViewModel addCartProductViewModel) async {
    print('update record => ${addCartProductViewModel.toJson()}');
    var dbClient = await database;
    return await dbClient!.update(users, addCartProductViewModel.productUnitMap()
        ,
        where: "${StringConstraint.productId} = ?", whereArgs: [addCartProductViewModel.productId]);
  }
// deleting an item from the cart screen
  Future<int> deleteCartItem(int id) async {
    print('delte record => ${id}');
    var dbClient = await database;
    return await dbClient!.delete(users, where: 'id = ?', whereArgs: [id]);
  }
}