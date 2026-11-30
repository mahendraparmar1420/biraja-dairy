class AddProductRequest {

  String? farmer_id;
  String? name;
  String? description;
  String? amount;
  String? quantity;
  String? unit;
  String? product_category_id;

  AddProductRequest({this.farmer_id,this.name,this.description,this.quantity,this.amount,this.product_category_id,this.unit});

  AddProductRequest.fromJson(Map<String, dynamic> json) {

    farmer_id = json['farmer_id'];
    name = json['name'];
    description = json['description'];
    amount = json['amount'];
    quantity = json['quantity'];
    unit = json['unit'];
    product_category_id = json['product_category_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['farmer_id'] = farmer_id;
    data['name'] = name;
    data['description'] = description;
    data['amount'] = amount;
    data['quantity'] = quantity;
    data['unit'] = unit;
    data['product_category_id'] = product_category_id;
    return data;
  }
}
