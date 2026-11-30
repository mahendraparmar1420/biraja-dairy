import 'package:dio/dio.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/update_address_request.dart';
import '../entity/update_address_response.dart';

class UpdateAddressDS {
  Stream<UpdateAddressResponse> updateAddressDs({required UpdateAddressRequest updateAddressRequest}) {
    FormData formData = FormData.fromMap(updateAddressRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.updateAddress,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        // "X-Authorization":
        // RestConstants.appKey,
        "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return UpdateAddressResponse.fromJson(response.data);
      },
    );
  }
}
