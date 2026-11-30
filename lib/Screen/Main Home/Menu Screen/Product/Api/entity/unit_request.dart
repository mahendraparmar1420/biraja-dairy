class UnitRequest {
  int? id;


  UnitRequest({this.id});

  UnitRequest.fromJson(Map<String, dynamic> json) {
    id= json['product_category_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_category_id'] = this.id;
    return data;
  }
}
