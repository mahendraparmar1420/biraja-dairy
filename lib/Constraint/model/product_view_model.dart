class ProductViewModel{
  int? id;
  String? image;
  String? productTitle;
  String? productPrice;
  String? productQty;
  String? productDisc;
  String? productUnit;

  ProductViewModel(
      {required this.id,
      required this.image,
      required this.productTitle,
      required this.productPrice,
      required this.productQty,
        required this.productUnit,
      this.productDisc,});

  ProductViewModel.formJson(Map<String, dynamic> json){
    id = json['id'];
    image = json['image'];
    productTitle = json['productTitle'];
    productPrice = json['productPrice'];
    productQty = json['productQty'];
    productDisc = json['productDisc'];
    productUnit = json['productUnit'];
  }

  Map<String, dynamic> toJson(){
    final Map<String,dynamic> data = <String,dynamic>{};
    data['id'] = id;
    data['image'] = image;
    data['productTitle'] = productTitle;
    data['productPrice'] = productPrice;
    data['productQty'] = productQty;
    data['productDisc'] = productDisc;
    data['productUnit'] = productUnit;
    return data;
  }
}