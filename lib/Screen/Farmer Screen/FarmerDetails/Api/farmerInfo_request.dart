class FarmerInfoRequest {
  String? id;


  FarmerInfoRequest(
      {
        this.id,
      });

  FarmerInfoRequest.fromJson(Map<String, dynamic> json) {
    id = json['id'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;

    return data;
  }
}
