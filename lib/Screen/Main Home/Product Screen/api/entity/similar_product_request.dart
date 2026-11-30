class SimilarProductRequest {
  String? farmerId;
  String? product_id;

  SimilarProductRequest({this.farmerId,this.product_id});

  SimilarProductRequest.fromJson(Map<String, dynamic> json) {
    farmerId = json['farmer_id'];
    product_id = json['product_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['farmer_id'] = farmerId;
    data['product_id'] = product_id;
    return data;
  }
}
