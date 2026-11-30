class MasterProductListResponse {
  List<ProductList>? data;

  MasterProductListResponse({this.data});

  MasterProductListResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <ProductList>[];
      json['data'].forEach((v) {
        data!.add(new ProductList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductList {
  int? id;
  String? name;
  String? imageName;
  String? imageNameUrl;

  ProductList({this.id, this.name, this.imageName, this.imageNameUrl});

  ProductList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    imageName = json['image_name'];
    imageNameUrl = json['image_name_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image_name'] = this.imageName;
    data['image_name_url'] = this.imageNameUrl;
    return data;
  }
}
