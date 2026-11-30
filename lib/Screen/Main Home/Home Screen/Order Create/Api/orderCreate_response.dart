class OrderCreatResponse {
  Data? data;

  OrderCreatResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? code;
  OrderCreateMessage? message;

  Data({this.code, this.message});

  Data.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'] != null ? new OrderCreateMessage.fromJson(json['message']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    if (this.message != null) {
      data['message'] = this.message!.toJson();
    }
    return data;
  }
}

class OrderCreateMessage {
  String? message;
  int? id;

  OrderCreateMessage({this.message, this.id});

  OrderCreateMessage.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['id'] = this.id;
    return data;
  }
}
