class SimilarProductListResponse {
  List<SimilarProductListData>? data;

  SimilarProductListResponse({this.data});

  SimilarProductListResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SimilarProductListData>[];
      json['data'].forEach((v) {
        data!.add(SimilarProductListData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SimilarProductListData {
  int? id;
  String? name;
  String? status;
  String? description;
  int? quantity;
  String? unit;
  int? amount;
  String? imageUrl;
  bool? isAdded = false;

  SimilarProductListData(
      {this.id,
        this.name,
        this.status,
        this.description,
        this.quantity,
        this.isAdded,
        this.unit,
        this.amount,
        this.imageUrl});

  SimilarProductListData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    description = json['description'];
    quantity = json['quantity'];
    unit = json['unit'];
    amount = json['amount'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['description'] = description;
    data['quantity'] = quantity;
    data['unit'] = unit;
    data['amount'] = amount;
    data['image_url'] = imageUrl;
    return data;
  }
}
