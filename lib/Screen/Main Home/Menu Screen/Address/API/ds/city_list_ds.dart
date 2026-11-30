import 'package:dio/dio.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';
import '../entity/city_list_response.dart';

class CityListDS {

  Stream<ViewCityResponse> cityListDS() {

    return RestClient()
        .dio()
        .get(RestConstants.city,
        options: Options(headers: {
          "Content-Type": "application/json",
          "Authorization" : "Bearer ${SharedPreference.localStorage
           .getString(SharedPrefConstraint.token)}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return ViewCityResponse.fromJson(response.data);
      },
    );
  }
}
