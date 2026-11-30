///File name : list_constraint.dart
///Developer: Jigar Bhakhar
///Date: 2nd May 2023
///Purpose : app all list
import 'model/address_view_model.dart';
import 'model/product_view_model.dart';

class ListConstraint {
  static const List<String> coverImage = [
    'assets/images/1.jpg',
    'assets/images/2.jpg',
    'assets/images/3.jpg',
    'assets/images/4.jpg',
    'assets/images/5.jpg',
  ];

    static List<ProductViewModel> productView = [
    ProductViewModel(
        id: 1,
        image: "assets/images/1.jpg",
        productTitle: "Combo",
        productPrice: "330",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 2,
        image: "assets/images/2.jpg",
        productTitle: "Combo 2",
        productPrice: "230",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 3,
        image: "assets/images/2.jpg",
        productTitle: "Combo 3",
        productPrice: "230",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 4,
        image: "assets/images/4.jpg",
        productTitle: "Butter",
        productPrice: "130",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 5,
        image: "assets/images/4.jpg",
        productTitle: "Butter",
        productPrice: "260",
        productQty: "1 L",
        productUnit: "0"),
  ];


  static List<ProductViewModel> similarProduct = [
    ProductViewModel(
        id: 1,
        image: "assets/images/1.jpg",
        productTitle: "Combo",
        productPrice: "330",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 2,
        image: "assets/images/2.jpg",
        productTitle: "Combo 2",
        productPrice: "230",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 3,
        image: "assets/images/2.jpg",
        productTitle: "Combo 3",
        productPrice: "230",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 4,
        image: "assets/images/4.jpg",
        productTitle: "Butter",
        productPrice: "130",
        productQty: "500 ML",
        productUnit: "0"),
    ProductViewModel(
        id: 5,
        image: "assets/images/4.jpg",
        productTitle: "Butter",
        productPrice: "260",
        productQty: "1 L",
        productUnit: "0"),
  ];
}

