import 'package:dio/dio.dart';
import '../../../../../Constraint/rest_constraint.dart';
import '../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../base/rest_client.dart';
import '../../../../../main.dart';
import '../entity/product_detail_response.dart';

class ProductDetailDs {
  Stream<ProductDetailResponse> productDetailDS(
      {
        required String productId,
      }) {
    return RestClient()
        .dio()
        .get(
      "${RestConstants.userProductList}product_id=$productId",
      options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization":
        "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
      }),
    )
        .asStream()
        .map(
          (response) {
        return ProductDetailResponse.fromJson(response.data);
      },
    );
  }
}
