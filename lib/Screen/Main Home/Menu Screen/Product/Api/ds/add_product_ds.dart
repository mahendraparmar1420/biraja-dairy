import 'package:dio/dio.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/add_product_request.dart';
import '../entity/add_product_response.dart';

class AddProductDS {
  Stream<AddProductResponse> addProductDs({required AddProductRequest addProductRequest}) {
    FormData formData = FormData.fromMap(addProductRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.addProduct,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        "Authorization": "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return AddProductResponse.fromJson(response.data);
      },
    );
  }
}
