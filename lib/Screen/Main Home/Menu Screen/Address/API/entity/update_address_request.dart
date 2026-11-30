class UpdateAddressRequest {
  String? id;
  String? houseNo;
  String? locality;
  String? landmark;
  String? pincode;
  String? city;
  UpdateAddressRequest({this.id,this.houseNo,this.locality,this.landmark,this.pincode,this.city});

  UpdateAddressRequest.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    houseNo = json['house_no/flat_no'];
    locality = json['locality/area'];
    landmark = json['landmark'];
    pincode = json['pincode'];
    city = json['city'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['house_no/flat_no'] = this.houseNo;
    data['locality/area'] = locality;
    data['landmark'] = landmark;
    data['pincode'] = pincode;
    data['city'] = city;
    return data;
  }
}
