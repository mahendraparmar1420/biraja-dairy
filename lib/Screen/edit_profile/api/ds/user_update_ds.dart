import 'package:dio/dio.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../constraint/rest_constraint.dart';
import '../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../main.dart';
import '../entity/user_update_request.dart';
import '../entity/user_update_response.dart';

class UserEditProfileDs {
  Stream<UserEditProfileResponse> userEditProfileDS(
      {required UserEditProfileRequest userEditProfileRequest}) {
    FormData formData = FormData.fromMap(userEditProfileRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.userEdit,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        // "Authorization":
        // "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}"
      }),
    )
        .asStream()
        .map(
          (response) {
        return UserEditProfileResponse.fromJson(response.data);
      },
    );
  }
}
