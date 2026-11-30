import 'package:dio/dio.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Payout_History/Api/paymentInfo_response.dart';
import '../../../../../../Constraint/rest_constraint.dart';
import '../../../../../../Constraint/shared_prefrence_constraint.dart';
import '../../../../../../base/rest_client.dart';
import '../../../../../../main.dart';

class PaymentDetailDS {
  Stream<PaymentDetailResponse> paymentDetailDS() {
    return RestClient()
        .dio()
        .get(
      RestConstants.payment,
      options: Options(
        headers: {
          "Content-Type": "application/json",
          // "Authorization" : "Bearer ${SharedPreference.localStorage.getString(SharedPrefConstraint.token)}",
          "Accept": "*/*",
        },
      ),
    )
        .asStream()
        .map(
          (response) {
        return PaymentDetailResponse.fromJson(response.data);
      },
    );
  }
}
