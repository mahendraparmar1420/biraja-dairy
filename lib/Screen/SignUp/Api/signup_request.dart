class SignUpRequest {
  String? name;
  String? mobile;
  String? email;
  String? password;
  String? token;
  String? deviceType;

  SignUpRequest(
      {this.name,
        this.mobile,
        this.email,
        this.token,
        this.deviceType,
        this.password});

  SignUpRequest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    mobile = json['mobile'];
    email = json['email'];
    password = json['password'];
    token=json['device_token'];
    deviceType=json['device_type'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['password'] = this.password;
    data['device_token']=this.token;
    data['device_type']=this.deviceType;

    return data;
  }
}
