class UserEditProfileResponse {
  EditUserData? data;
  Error? error;


  UserEditProfileResponse({this.data,this.error});

  UserEditProfileResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ?  EditUserData.fromJson(json['data']) : null;
    error = json['error'] != null ?  Error.fromJson(json['error']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (error != null) {
      data['error'] = error!.toJson();
    }

    return data;
  }
}

class EditUserData {
  int? id;
  String? name;
  String? mobile;
  String? email;
  String? status;
  String? image;

  EditUserData({this.id, this.name, this.mobile, this.email, this.status, this.image});

  EditUserData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    status = json['status'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['mobile'] = mobile;
    data['email'] = email;
    data['status'] = status;
    data['image'] = image;
    return data;
  }
}

class Error {
  int? code;
  String? message;

  Error({this.code, this.message, });

  Error.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    return data;
  }
}