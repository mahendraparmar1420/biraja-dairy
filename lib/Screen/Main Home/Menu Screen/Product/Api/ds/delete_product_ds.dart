import 'package:dio/dio.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../entity/delete_product_request.dart';
import '../entity/delete_product_response.dart';

class DeleteProductDS {
  Stream<DeleteProductResponse> deleteProductDs({required DeleteProductRequest deleteProductRequest}) {
    FormData formData = FormData.fromMap(deleteProductRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.deleteProduct,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        // "X-Authorization":
        // RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return DeleteProductResponse.fromJson(response.data);
      },
    );
  }
}
