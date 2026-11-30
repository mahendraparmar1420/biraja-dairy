import 'package:dio/dio.dart';

import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/view_all_address_response.dart';

class ViewAllAddressDS {
  Stream<ViewAllAddressResponse> viewAllAddressDS() {
    return RestClient()
        .dio()
        .post(RestConstants.viewAllAddress,
        options: Options(headers: {
          "Content-Type": "application/json",
          // "X-Authorization":
          // RestConstants.appKey,
          "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return ViewAllAddressResponse.fromJson(response.data);
      },
    );
  }
}
