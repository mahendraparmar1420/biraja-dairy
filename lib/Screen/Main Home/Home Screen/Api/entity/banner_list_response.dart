class BannerListResponse {
  List<BannerList>? data;

  BannerListResponse({this.data});

  BannerListResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <BannerList>[];
      json['data'].forEach((v) {
        data!.add(new BannerList.fromJson(v));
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

class BannerList {
  int? id;
  String? bannerUrl;
  String? sequence;

  BannerList({this.id, this.bannerUrl, this.sequence});

  BannerList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bannerUrl = json['banner_url'];
    sequence = json['sequence'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['banner_url'] = this.bannerUrl;
    data['sequence'] = this.sequence;
    return data;
  }
}
