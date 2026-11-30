import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/SignUp/Api/signup_request.dart';
import 'package:milk_basket/Screen/SignUp/Api/signup_response.dart';
import '../../../../../base/rest_client.dart';
import '../../../../../constraint/rest_constraint.dart';
import '../../../Constraint/string_constraint.dart';

class SignupDS {
  Stream<SignUpResponse> signupDS({required SignUpRequest signupRequest,required userRole}) {
    FormData formData = FormData.fromMap(signupRequest.toJson());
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
