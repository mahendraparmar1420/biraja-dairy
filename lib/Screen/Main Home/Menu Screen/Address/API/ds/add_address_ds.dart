import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_response.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';

class AddAddressDS {
  Stream<AddAddressResponse> addAddressDs({required AddAddressRequest addAddressRequest}) {
    FormData formData = FormData.fromMap(addAddressRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.addAddress,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
         "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return AddAddressResponse.fromJson(response.data);
      },
    );
  }
}
