//
//
// class FarmerOrderResponse {
//   List<UserDataList>? data;
//
//   FarmerOrderResponse({this.data});
//
//   FarmerOrderResponse.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <UserDataList>[];
//       json['data'].forEach((v) {
//         data!.add(new UserDataList.fromJson(v));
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
// class UserDataList {
//   int? id;
//   int? uniqueId;
//   String? paymentStatus;
//   String? orderStatus;
//   List<ShippingStatus>? shippingStatus;
//   int? amount;
//   String? shippingDate;
//   Address? address;
//   List<OrderHistory>? orderHistory;
//
//   UserDataList(
//       {this.id,
//         this.uniqueId,
//         this.paymentStatus,
//         this.orderStatus,
//         this.shippingStatus,
//         this.amount,
//         this.shippingDate,
//         this.address,
//         this.orderHistory});
//
//   UserDataList.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     uniqueId = json['unique_id'];
//     paymentStatus = json['payment_status'];
//     orderStatus = json['order_status'];
//     if (json['shipping_status'] != null) {
//       shippingStatus = <ShippingStatus>[];
//       json['shipping_status'].forEach((v) {
//         shippingStatus!.add(new ShippingStatus.fromJson(v));
//       });
//     }
//     amount = json['amount'];
//     shippingDate = json['shipping_date'];
//     address =
//     json['address'] != null ? new Address.fromJson(json['address']) : null;
//     if (json['order_history'] != null) {
//       orderHistory = <OrderHistory>[];
//       json['order_history'].forEach((v) {
//         orderHistory!.add(new OrderHistory.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['unique_id'] = this.uniqueId;
//     data['payment_status'] = this.paymentStatus;
//     data['order_status'] = this.orderStatus;
//     if (this.shippingStatus != null) {
//       data['shipping_status'] =
//           this.shippingStatus!.map((v) => v.toJson()).toList();
//     }
//     data['amount'] = this.amount;
//     data['shipping_date'] = this.shippingDate;
//     if (this.address != null) {
//       data['address'] = this.address!.toJson();
//     }
//     if (this.orderHistory != null) {
//       data['order_history'] =
//           this.orderHistory!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class ShippingStatus {
//   int? id;
//   String? shippingStatus;
//   String? dateTime;
//
//   ShippingStatus({this.id, this.shippingStatus, this.dateTime});
//
//   ShippingStatus.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     shippingStatus = json['shipping_status'];
//     dateTime = json['date_time'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['shipping_status'] = this.shippingStatus;
//     data['date_time'] = this.dateTime;
//     return data;
//   }
// }
//
// class Address {
//   int? id;
//   String? userId;
//   String? houseNoFlatNo;
//   String? localityArea;
//   String? landmark;
//   String? pincode;
//   String? city;
//   String? createdAt;
//   String? updatedAt;
//
//   Address(
//       {this.id,
//         this.userId,
//         this.houseNoFlatNo,
//         this.localityArea,
//         this.landmark,
//         this.pincode,
//         this.city,
//         this.createdAt,
//         this.updatedAt});
//
//   Address.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userId = json['user_id'];
//     houseNoFlatNo = json['house_no/flat_no'];
//     localityArea = json['locality/area'];
//     landmark = json['landmark'];
//     pincode = json['pincode'];
//     city = json['city'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['user_id'] = this.userId;
//     data['house_no/flat_no'] = this.houseNoFlatNo;
//     data['locality/area'] = this.localityArea;
//     data['landmark'] = this.landmark;
//     data['pincode'] = this.pincode;
//     data['city'] = this.city;
//     data['created_at'] = this.createdAt;
//     data['updated_at'] = this.updatedAt;
//     return data;
//   }
// }
//
// class OrderHistory {
//   int? id;
//   String? userName;
//   String? userMobileNo;
//   String? farmerName;
//   String? farmerEmail;
//   String? product;
//   String? productCategory;
//   String? productImage;
//   int? amount;
//   int? quantity;
//   String? unit;
//
//   OrderHistory(
//       {this.id,
//         this.userName,
//         this.userMobileNo,
//         this.farmerName,
//         this.farmerEmail,
//         this.product,
//         this.productCategory,
//         this.productImage,
//         this.amount,
//         this.quantity,
//       this.unit});
//
//   OrderHistory.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userName = json['user_name'];
//     userMobileNo = json['user_mobile_no'];
//     farmerName = json['farmer_name'];
//     farmerEmail = json['farmer_email'];
//     product = json['product'];
//     productCategory = json['product_category'];
//     productImage = json['product_image'];
//     amount = json['amount'];
//     quantity = json['quantity'];
//     unit = json['unit'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['user_name'] = this.userName;
//     data['user_mobile_no'] = this.userMobileNo;
//     data['farmer_name'] = this.farmerName;
//     data['farmer_email'] = this.farmerEmail;
//     data['product'] = this.product;
//     data['product_category'] = this.productCategory;
//     data['product_image'] = this.productImage;
//     data['amount'] = this.amount;
//     data['quantity'] = this.quantity;
//     data['unit'] = this.unit;
//     return data;
//   }
// }
//

class FarmerOrderResponse {
  List<UserDataList>? data;

  FarmerOrderResponse({this.data});

  FarmerOrderResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <UserDataList>[];
      json['data'].forEach((v) {
        data!.add(new UserDataList.fromJson(v));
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

class UserDataList {
  int? id;
  int? uniqueId;
  String? paymentStatus;
  String? orderStatus;
  ShippingStatus? shippingStatus;
  int? amount;
  String? shippingDate;
  Address? address;
  List<OrderHistory>? orderHistory;

  UserDataList(
      {this.id,
        this.uniqueId,
        this.paymentStatus,
        this.orderStatus,
        this.shippingStatus,
        this.amount,
        this.shippingDate,
        this.address,
        this.orderHistory});

  UserDataList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uniqueId = json['unique_id'];
    paymentStatus = json['payment_status'];
    orderStatus = json['order_status'];
    shippingStatus = json['shipping_status'] != null
        ? new ShippingStatus.fromJson(json['shipping_status'])
        : null;
    amount = json['amount'];
    shippingDate = json['shipping_date'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    if (json['order_history'] != null) {
      orderHistory = <OrderHistory>[];
      json['order_history'].forEach((v) {
        orderHistory!.add(new OrderHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['unique_id'] = this.uniqueId;
    data['payment_status'] = this.paymentStatus;
    data['order_status'] = this.orderStatus;
    if (this.shippingStatus != null) {
      data['shipping_status'] = this.shippingStatus!.toJson();
    }
    data['amount'] = this.amount;
    data['shipping_date'] = this.shippingDate;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    if (this.orderHistory != null) {
      data['order_history'] =
          this.orderHistory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShippingStatus {
  int? id;
  String? shippingStatus;
  String? dateTime;

  ShippingStatus({this.id, this.shippingStatus, this.dateTime});

  ShippingStatus.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shippingStatus = json['shipping_status'];
    dateTime = json['date_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['shipping_status'] = this.shippingStatus;
    data['date_time'] = this.dateTime;
    return data;
  }
}

class Address {
  int? id;
  String? userId;
  String? houseNoFlatNo;
  String? localityArea;
  String? landmark;
  String? pincode;
  String? city;
  String? createdAt;
  String? updatedAt;

  Address(
      {this.id,
        this.userId,
        this.houseNoFlatNo,
        this.localityArea,
        this.landmark,
        this.pincode,
        this.city,
        this.createdAt,
        this.updatedAt});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    houseNoFlatNo = json['house_no/flat_no'];
    localityArea = json['locality/area'];
    landmark = json['landmark'];
    pincode = json['pincode'];
    city = json['city'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['house_no/flat_no'] = this.houseNoFlatNo;
    data['locality/area'] = this.localityArea;
    data['landmark'] = this.landmark;
    data['pincode'] = this.pincode;
    data['city'] = this.city;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class OrderHistory {
  int? id;
  String? userName;
  String? userMobileNo;
  String? farmerName;
  String? farmerEmail;
  String? product;
  String? productCategory;
  String? productImage;
  int? amount;
  int? quantity;
  String? unit;

  OrderHistory(
      {this.id,
        this.userName,
        this.userMobileNo,
        this.farmerName,
        this.farmerEmail,
        this.product,
        this.productCategory,
        this.productImage,
        this.amount,
        this.quantity,
        this.unit});

  OrderHistory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userName = json['user_name'];
    userMobileNo = json['user_mobile_no'];
    farmerName = json['farmer_name'];
    farmerEmail = json['farmer_email'];
    product = json['product'];
    productCategory = json['product_category'];
    productImage = json['product_image'];
    amount = json['amount'];
    quantity = json['quantity'];
    unit = json['unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_name'] = this.userName;
    data['user_mobile_no'] = this.userMobileNo;
    data['farmer_name'] = this.farmerName;
    data['farmer_email'] = this.farmerEmail;
    data['product'] = this.product;
    data['product_category'] = this.productCategory;
    data['product_image'] = this.productImage;
    data['amount'] = this.amount;
    data['quantity'] = this.quantity;
    data['unit'] = this.unit;
    return data;
  }
}
