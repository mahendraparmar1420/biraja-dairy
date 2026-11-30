class ViewAllAddressResponse {
  List<AllAddressData>? data;

  ViewAllAddressResponse({this.data});

  ViewAllAddressResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <AllAddressData>[];
      json['data'].forEach((v) {
        data!.add(new AllAddressData.fromJson(v));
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

class AllAddressData {
  int? id;
  String? houseNoFlatNo;
  String? localityArea;
  String? landmark;
  String? pincode;
  String? city;

  AllAddressData(
      {this.id,
        this.houseNoFlatNo,
        this.localityArea,
        this.landmark,
        this.pincode,
        this.city});

  AllAddressData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    houseNoFlatNo = json['house_no/flat_no'];
    localityArea = json['locality/area'];
    landmark = json['landmark'];
    pincode = json['pincode'];
    city = json['city'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['house_no/flat_no'] = this.houseNoFlatNo;
    data['locality/area'] = this.localityArea;
    data['landmark'] = this.landmark;
    data['pincode'] = this.pincode;
    data['city'] = this.city;
    return data;
  }
}
