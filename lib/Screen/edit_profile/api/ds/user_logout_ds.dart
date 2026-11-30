import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/edit_profile/api/entity/user_logout_response.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';

class UserLogoutDS {
  Stream<UserLogOutResponse> userLogoutDS() {
    return RestClient()
        .dio()
        .post(RestConstants.userLogout,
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
        return UserLogOutResponse.fromJson(response.data);
      },
    );
  }
}
