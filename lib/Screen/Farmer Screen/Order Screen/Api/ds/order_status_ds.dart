

import 'package:dio/dio.dart';

import '../../../../../Constraint/rest_constraint.dart';
import '../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../base/rest_client.dart';
import '../../../../../main.dart';
import '../entity/order_status_request.dart';
import '../entity/order_status_response.dart';

class OrderStatusDS {
  Stream<OrderStatusResponse> orderStatusDS({required OrderStatusRequest orderStatusRequest}) {
    FormData formData = FormData.fromMap(orderStatusRequest.toJson());
    return RestClient()
        .dio()
        .post(RestConstants.orderUpdate,
        data: formData,
        options: Options(headers: {
          "Content-Type": "multipart/formdata",
          // "X-Authorization":
          // RestConstants.appKey,
          "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
    "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return OrderStatusResponse.fromJson(response.data);
      },
    );
  }
}
