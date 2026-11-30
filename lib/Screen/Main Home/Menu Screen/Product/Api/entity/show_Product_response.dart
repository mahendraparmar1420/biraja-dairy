// class ShowProductResponse {
//   List<ShowProductDataList>? data;
//
//   ShowProductResponse({this.data});
//
//   ShowProductResponse.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <ShowProductDataList>[];
//       json['data'].forEach((v) {
//         data!.add(new ShowProductDataList.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class ShowProductDataList {
//   int? id;
//   String? name;
//   String? status;
//   String? description;
//   int? amount;
//   int? quantity;
//   String? unit;
//   ProductCategory? productCategory;
//   FarmerInformation? farmerInformation;
//
//   ShowProductDataList(
//       {this.id,
//         this.name,
//         this.status,
//         this.description,
//         this.amount,
//         this.quantity,
//         this.unit,
//         this.productCategory,
//         this.farmerInformation});
//
//   ShowProductDataList.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     status = json['status'];
//     description = json['description'];
//     amount = json['amount'];
//     quantity = json['quantity'];
//     unit = json['unit'];
//     productCategory = json['product_category'] != null
//         ? new ProductCategory.fromJson(json['product_category'])
//         : null;
//     farmerInformation = json['farmer_information'] != null
//         ? new FarmerInformation.fromJson(json['farmer_information'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     data['status'] = this.status;
//     data['description'] = this.description;
//     data['amount'] = this.amount;
//     data['quantity'] = this.quantity;
//     data['unit'] = this.unit;
//     if (this.productCategory != null) {
//       data['product_category'] = this.productCategory!.toJson();
//     }
//     if (this.farmerInformation != null) {
//       data['farmer_information'] = this.farmerInformation!.toJson();
//     }
//     return data;
//   }
// }
//
// class ProductCategory {
//   int? id;
//   String? name;
//   String? imageNameUrl;
//
//   ProductCategory({this.id, this.name, this.imageNameUrl});
//
//   ProductCategory.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     imageNameUrl = json['image_name_url'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     data['image_name_url'] = this.imageNameUrl;
//     return data;
//   }
// }
//
// class FarmerInformation {
//   int? id;
//   String? name;
//   String? mobile;
//   String? email;
//   String? status;
//   String? image;
//
//   FarmerInformation(
//       {this.id, this.name, this.mobile, this.email, this.status, this.image});
//
//   FarmerInformation.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     mobile = json['mobile'];
//     email = json['email'];
//     status = json['status'];
//     image = json['image'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     data['mobile'] = this.mobile;
//     data['email'] = this.email;
//     data['status'] = this.status;
//     data['image'] = this.image;
//     return data;
//   }
// }


class ShowProductResponse {
  List<ShowProductDataList>? data;

  ShowProductResponse({this.data});

  ShowProductResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <ShowProductDataList>[];
      json['data'].forEach((v) {
        data!.add(new ShowProductDataList.fromJson(v));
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

class ShowProductDataList {
  int? id;
  String? name;
  String? image;
  List<Products>? products;

  ShowProductDataList({this.id, this.name, this.image, this.products});

  ShowProductDataList.fromJson(Map<String, dynamic> json) {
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

