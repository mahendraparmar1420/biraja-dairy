import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/FarmerDetails/Api/farmerInfo_request.dart';import '../../../../../base/rest_client.dart';
import '../../../../constraint/rest_constraint.dart';
import '../../../../constraint/shared_prefrence_constraint.dart';
import '../../../../main.dart';
import 'farmerInfo_response.dart';

class FarmerInfoDS {



  Stream<FarmerInfoResponse> farmerDS({required FarmerInfoRequest farmerInfoRequest}) {
    FormData formData = FormData.fromMap(farmerInfoRequest.toJson());
    return RestClient()
        .dio()
        .post(RestConstants.farmerInfo,
        data: formData,
        options: Options(headers: {
          "Content-Type": "application/json",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return FarmerInfoResponse.fromJson(response.data);
      },
    );
  }
}




