import 'package:dio/dio.dart';
import '../../../../../base/rest_client.dart';
import '../../../../constraint/rest_constraint.dart';
import '../../../Constraint/string_constraint.dart';
import '../../SignUp/Api/signup_response.dart';
import 'login_request.dart';

class LoginDS {
  Stream<SignUpResponse> loginDS({required LoginRequest loginRequest, required userRole}) {
    FormData formData = FormData.fromMap(loginRequest.toJson());
    return RestClient()
        .dio()
        .post(
      userRole == StringConstraint.user ?
          RestConstants.signup : RestConstants.farmerSignup,
          data: formData,
          options: Options(headers: {
            "Content-Type": "multipart/formdata",
            "Accept": "*/*"
          }),
        )
        .asStream()
        .map(
      (response) {
        return SignUpResponse.fromJson(response.data);
      },
    );
  }
}
