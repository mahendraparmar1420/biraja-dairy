import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/order_history_list_response.dart';

class OrderHistoryListDS {
  Stream<OrderHistoryListResponse> orderHistoryDS() {
    return RestClient()
        .dio()
        .get(RestConstants.userOrderHistoryList,
        options: Options(headers: {
          "Content-Type": "application/json",
          "Authorization" : "Bearer ${SharedPreference.localStorage
           .getString(SharedPrefConstraint.token)}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return OrderHistoryListResponse.fromJson(response.data);
      },
    );
  }
}
