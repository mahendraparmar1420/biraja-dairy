import 'package:dio/dio.dart';
import 'package:milk_basket/main.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import 'master_Product_response.dart';

class MasterProductListDs {
  Stream<MasterProductListResponse> masterProductListDS() {
    return RestClient()
        .dio()
        .get(
      RestConstants.masterProduct,
      options: Options(headers: {
        "Content-Type": "application/json",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return MasterProductListResponse.fromJson(response.data);
      },
    );
  }
}
