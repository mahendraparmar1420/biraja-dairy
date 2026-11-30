class PaymentDetailResponse {
  PaymentDetailData? data;

  PaymentDetailResponse({this.data});

  PaymentDetailResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new PaymentDetailData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class PaymentDetailData {
  int? id;
  String? name;
  String? mobile;
  String? email;
  String? address;
  String? qrcode;

  PaymentDetailData(
      {this.id, this.name, this.mobile, this.email, this.address, this.qrcode});

  PaymentDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    address = json['address'];
    qrcode = json['qrcode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['address'] = this.address;
    data['qrcode'] = this.qrcode;
    return data;
  }
}
