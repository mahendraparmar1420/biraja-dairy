class OrderCreateRequest {
  int? addressId;
  List<ProductList>? productList;

  OrderCreateRequest({this.addressId, this.productList});

  OrderCreateRequest.fromJson(Map<String, dynamic> json) {
    addressId = json['address_id'];
    if (json['product_list'] != null) {
      productList = <ProductList>[];
      json['product_list'].forEach((v) {
        productList!.add(new ProductList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address_id'] = this.addressId;
    if (this.productList != null) {
      data['product_list'] = this.productList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductList {
  String? productId;
  String? farmerId;
  int? amount;
  int? quantity;
  String? unit;

  ProductList(
      {this.productId, this.farmerId, this.amount, this.quantity, this.unit});

  ProductList.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    farmerId = json['farmer_id'];
    amount = json['amount'];
    quantity = json['quantity'];
    unit = json['unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['farmer_id'] = this.farmerId;
    data['amount'] = this.amount;
    data['quantity'] = this.quantity;
    data['unit'] = this.unit;
    return data;
  }
}
