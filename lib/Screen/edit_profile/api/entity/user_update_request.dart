import 'package:dio/dio.dart';

class UserEditProfileRequest {
  String? name;
  String? mobile;
  String? email;
  MultipartFile? image;

  UserEditProfileRequest(
      { this.name,
        this.mobile,
        this.email,
        this.image,
      });

  UserEditProfileRequest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['mobile'] = mobile;
    data['email'] = email;
    data['image'] = image;
    return data;
  }
}
