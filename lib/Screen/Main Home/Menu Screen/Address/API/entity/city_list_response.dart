class ViewCityResponse {
  List<CityResponse>? data;

  ViewCityResponse({this.data});

  ViewCityResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CityResponse>[];
      json['data'].forEach((v) {
        data!.add(new CityResponse.fromJson(v));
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

class CityResponse {
  int? id;
  String? name;

  CityResponse({this.id, this.name});

  CityResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
