class OrderUserStatusRequest {
  String? id;
  String? order_status;
  String? shipping_status;
  String? date_time;

  OrderUserStatusRequest(
      {this.id, this.order_status, this.shipping_status, this.date_time});

  OrderUserStatusRequest.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    order_status = json['order_status'];
    shipping_status = json['shipping_status'];
    date_time = json['date_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['order_status'] = this.order_status;
    data['shipping_status'] = this.shipping_status;
    data['date_time'] = this.date_time;

    return data;
  }
}
