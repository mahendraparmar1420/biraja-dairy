

class FarmerInfoResponse {
  FarmerData? data;

  FarmerInfoResponse({this.data});

  FarmerInfoResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new FarmerData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class FarmerData {
  int? id;
  String? name;
  String? mobile;
  String? email;
  String? status;
  String? upiId;
  String? image;
  String? qrcode;

  FarmerData(
      {this.id,
        this.name,
        this.mobile,
        this.email,
        this.status,
        this.upiId,

        this.image,
        this.qrcode});

  FarmerData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    status = json['status'];
    upiId = json['upi_id'];
    image = json['image'];
    qrcode = json['qrcode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['status'] = this.status;
    data['upi_id'] = this.upiId;
    data['image'] = this.image;
    data['qrcode'] = this.qrcode;
    return data;
  }
}

