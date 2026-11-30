import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../main.dart';
import '../entity/product_category_reponse.dart';

class ProductCategoryListDS {

  Stream<ProductCategoryListResponse> productCategoryDS() {
    return RestClient()
        .dio()
        .get(RestConstants.productCategoryList,
        options: Options(headers: {
          "Content-Type": "application/json",
           "Authorization" : "Bearer ${SharedPreference.localStorage
            .getString(SharedPrefConstraint.token)}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return ProductCategoryListResponse.fromJson(response.data);
      },
    );
  }
}
