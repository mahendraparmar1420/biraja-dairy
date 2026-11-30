import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/api/entity/similar_product_request.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/similar_product_reponse.dart';

class SimilarProductListDS {
  Stream<SimilarProductListResponse> similarProductDs({required SimilarProductRequest similarProductRequest}) {
    FormData formData = FormData.fromMap(similarProductRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.similarProduct,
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
        return SimilarProductListResponse.fromJson(response.data);
      },
    );
  }
}
