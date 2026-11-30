class ProductCategoryListResponse {
  List<ProductCategoryData>? data;

  ProductCategoryListResponse({this.data});

  ProductCategoryListResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <ProductCategoryData>[];
      json['data'].forEach((v) {
        data!.add(new ProductCategoryData.fromJson(v));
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

class ProductCategoryData {
  int? id;
  String? name;
  String? image;
  bool? isAdded = false;


  List<Products>? products;

  ProductCategoryData({this.id, this.name, this.image, this.products,this.isAdded});

  ProductCategoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image'] = this.image;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  int? id;
  String? name;
  String? status;
  String? description;
  int? quantity;
  String? unit;
  int? amount;
  FarmerInformation? farmerInformation;

  Products(
      {this.id,
        this.name,
        this.status,
        this.description,
        this.quantity,
        this.unit,
        this.amount,
        this.farmerInformation});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    description = json['description'];
    quantity = json['quantity'];
    unit = json['unit'];
    amount = json['amount'];
    farmerInformation = json['farmer_information'] != null
        ? new FarmerInformation.fromJson(json['farmer_information'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['status'] = this.status;
    data['description'] = this.description;
    data['quantity'] = this.quantity;
    data['unit'] = this.unit;
    data['amount'] = this.amount;
    if (this.farmerInformation != null) {
      data['farmer_information'] = this.farmerInformation!.toJson();
    }
    return data;
  }
}

class FarmerInformation {
  int? id;
  String? name;
  String? mobile;
  String? email;
  String? status;
  String? image;

  FarmerInformation(
      {this.id, this.name, this.mobile, this.email, this.status, this.image});

  FarmerInformation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    status = json['status'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['status'] = this.status;
    data['image'] = this.image;
    return data;
  }
}

