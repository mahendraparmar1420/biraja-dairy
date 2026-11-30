import 'package:dio/dio.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/delete_address_request.dart';
import '../entity/delete_address_response.dart';

class DeleteAddressDS {
  Stream<DeleteAddressResponse> deleteAddressDs({required DeleteAddressRequest deleteAddressRequest}) {
    FormData formData = FormData.fromMap(deleteAddressRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.deleteAddress,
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
        return DeleteAddressResponse.fromJson(response.data);
      },
    );
  }
}
