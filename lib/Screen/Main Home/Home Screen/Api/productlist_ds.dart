import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/Api/productlist_response.dart';
import '../../../../../base/rest_client.dart';
import '../../../../constraint/rest_constraint.dart';
import '../../../../constraint/shared_prefrence_constraint.dart';
import '../../../../main.dart';


class ProductListDs {
  Stream<ProductListResponse> productListDS(
      {required String page,
      required String limit,}) {
    return RestClient()
        .dio()
        .get(
          "${RestConstants.productList}Page=$page&Limit=$limit",
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization":
                "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
          }),
        )
        .asStream()
        .map(
      (response) {
        return ProductListResponse.fromJson(response.data);
      },
    );
  }
}
