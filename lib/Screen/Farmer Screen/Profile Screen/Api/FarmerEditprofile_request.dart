import 'package:dio/dio.dart';

class FarmerEditProfileRequest {
  String? name;
  String? mobile;
  String? email;
 MultipartFile? image;
  MultipartFile? qrcode;
  String? upiId;


  FarmerEditProfileRequest(
      { this.name,
        this.mobile,
        this.email,
        this.image,
       this.qrcode,
        this.upiId
      });

  FarmerEditProfileRequest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
   image = json['image'];
   qrcode = json['qrcode'];
    upiId = json['upi_id'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['mobile'] = mobile;
    data['email'] = email;
   data['image'] = image;
   data['qrcode'] = qrcode;
    data['upi_id'] = this.upiId;

    return data;
  }
}
