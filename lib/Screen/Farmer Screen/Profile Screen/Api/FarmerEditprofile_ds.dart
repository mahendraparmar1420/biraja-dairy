import 'package:dio/dio.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../constraint/rest_constraint.dart';
import '../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../main.dart';
import 'FarmerEditprofile_request.dart';
import 'FarmerEditprofile_response.dart';

class FarmerEditProfileDs {
  Stream<FarmerEditProfileResponse> farmerEditProfileDS(
      {required FarmerEditProfileRequest farmerEditProfileRequest}) {
    FormData formData = FormData.fromMap(farmerEditProfileRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.farmerEditProfile,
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
        return FarmerEditProfileResponse.fromJson(response.data);
      },
    );
  }
}
