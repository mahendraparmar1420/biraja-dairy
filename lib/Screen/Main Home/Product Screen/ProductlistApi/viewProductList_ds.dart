import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/ProductlistApi/viewProductList_response.dart';
import '../../../../../base/rest_client.dart';
import '../../../../constraint/rest_constraint.dart';
import '../../../../constraint/shared_prefrence_constraint.dart';
import '../../../../main.dart';

class ViewProductListDs {
  Stream<ViewProductListResponse> viewProductListDS(
      {
        String? screenName,
        required String masterProductId,
        // required String productId,
 }) {
    return RestClient()
        .dio()
        .get(
          "${RestConstants.userProductList}master_product_id=${masterProductId}",
              // "&product_id=$productId",
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization":
                "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
          }),
        )
        .asStream()
        .map(
      (response) {
        return ViewProductListResponse.fromJson(response.data);
      },
    );
  }
}
