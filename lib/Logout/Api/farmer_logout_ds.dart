import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import 'farmer_logout_response.dart';

class FarmerLogoutDS {
  Stream<FarmerLogOutResponse> farmerLogoutDS() {
    return RestClient()
        .dio()
        .post(RestConstants.farmerLogout,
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
        return FarmerLogOutResponse.fromJson(response.data);
      },
    );
  }
}
