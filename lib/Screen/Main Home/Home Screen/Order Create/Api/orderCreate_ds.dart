import 'package:dio/dio.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../constraint/rest_constraint.dart';
import '../../../../../../constraint/shared_prefrence_constraint.dart';
import '../../../../../../main.dart';
import 'orderCreate_request.dart';
import 'orderCreate_response.dart';

class OrderCreateDs {
  Stream<OrderCreatResponse> orderCreateDS(
      {required OrderCreateRequest orderCreateRequest}) {
    return RestClient()
        .dio()
        .post(
          RestConstants.orderCreate,
          data: orderCreateRequest.toJson(),
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization":
                "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}"
          }),
        )
        .asStream()
        .map(
      (response) {
        return OrderCreatResponse.fromJson(response.data);
      },
    );
  }
}
