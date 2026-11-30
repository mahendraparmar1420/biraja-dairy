class LoginRequest {
  String? mobile;
  String? token;
  String? deviceType;


  LoginRequest({this.mobile,this.token,this.deviceType});

  LoginRequest.fromJson(Map<String, dynamic> json) {
    mobile = json['mobile'];
    token=json['device_token'];
    deviceType=json['device_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mobile'] = this.mobile;
    data['device_token']=this.token;
    data['device_type']=this.deviceType;

    return data;
  }
}
