import 'package:dio/dio.dart';
import '../../../../../../Constraint/get_users_data.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../main.dart';
import '../entity/banner_list_response.dart';

class BannerListDS {

  Stream<BannerListResponse> bannerListDS() {
    print("token is token is ${SharedPreference.localStorage
        .getString(SharedPrefConstraint.token)}");
    return RestClient()
        .dio()
        .get(RestConstants.banner,
        options: Options(headers: {
          "Content-Type": "application/json",
           // "Authorization" : "Bearer ${SharedPreference.localStorage
           //  .getString(SharedPrefConstraint.token)}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return BannerListResponse.fromJson(response.data);
      },
    );
  }
}
