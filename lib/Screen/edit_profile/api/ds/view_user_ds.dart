import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/view_user_response.dart';

class ViewUserDS {
  Stream<UserDetailResponse> viewUserDS() {
    return RestClient()
        .dio()
        .get(RestConstants.viewUser,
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
        return UserDetailResponse.fromJson(response.data);
      },
    );
  }
}
