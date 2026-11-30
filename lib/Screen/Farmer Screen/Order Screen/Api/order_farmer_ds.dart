import 'package:dio/dio.dart';
import 'package:milk_basket/Constraint/shared_prefrence_constraint.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/Api/order_farmer_response.dart';
import 'package:milk_basket/main.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../base/rest_client.dart';
import 'order_farmer_request.dart';

class FarmerOrderDS {
  Stream<FarmerOrderResponse> farmerOrderDS({required FarmerOrderRequest farmerOrderRequest}) {
    FormData formData = FormData.fromMap(farmerOrderRequest.toJson());
    return RestClient()
        .dio()
        .post(RestConstants.farmerOrder,
        data: formData,
        options: Options(headers: {
          "Content-Type": "application/json",
          "Authorization" : "Bearer "
              // "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiN2MwNDM5YzczMmM5ODljZDJkYTYwMGI2ODM1MTBlNGQ4NDNjMjUyMDU2ZjdjY2U1ZTBlZjIxZGE0NTU3YzNlNjBjM2YyMDFmOGM5NThmYTAiLCJpYXQiOjE2ODkzMjY1MTMuMTE3NDEyLCJuYmYiOjE2ODkzMjY1MTMuMTE3NDE0LCJleHAiOjE3MjA5NDg5MTMuMTEzMTI0LCJzdWIiOiIyMCIsInNjb3BlcyI6W119.o0AX5o4E0xKXoB3_YD5PXWSLzRilzW4485FOS2-SLNGnm02OOuxtvJt1k6rurEw4cpb79Td3qr51zNwLcSnROswEn7Dp9x_TlQnElI_suJhQ62zlvTLt7GPg6q_eBL8ueFKJYu5Q4-l0eI7weshVi-Fy32cCiLia9YxDVnMQEObaTnKdBnSFU6gCgBhwq0mokCS2anQJiNOYKzhemd5cqXGhtsIRPLHrHRCbR904pm7jWXewgMX7aV3hlIU-VaDWqpp4lzxewKf4gxl01wAUkRSEMq-GSS1gG6h9J5abOoF1pXMnH-b0_JSoIB4o5nGrAWw2KAHoydlRoU4heSmxF_wkk1AqFmXCxyg-Tgfe_bJQ3nJd2Nyqitoxd5LJCMCpy-SH5N1S1WfAcy7UUF3pAp5w9iGYFs_ADUmVEJju7wtc_NiVKiwRpjzzMWHxTNQf2itLQWYX9q7QgTaDaTCJIqfI335OJuYlV-QsJ7aU3x62fO5AG68HSagppAK167aI5jenXQULYsVEmYHIG14JBtYBE9k9I640Rm46txie3zQmxvM2s1PX8rXSV-TXEQpz9N3Db9xx0MAGPFBP1kCCtMhjnY1k5JKIsFjo4yZ7You1xbI9yD0YIlC9XDvSWdehB5Z-oaFcSy_KeOguDQoQcY26D3EYMG_u5-LS5VC-Qp8",
              "${SharedPreference.localStorage
              .getString(SharedPrefConstraint.token)}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return FarmerOrderResponse.fromJson(response.data);
      },
    );
  }
}

