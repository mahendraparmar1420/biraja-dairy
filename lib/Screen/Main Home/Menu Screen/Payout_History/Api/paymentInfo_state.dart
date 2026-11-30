import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Payout_History/Api/paymentInfo_response.dart';

import '../../../../../../base/base_ui_state.dart';

class PaymentDetailState extends BaseUiState<PaymentDetailResponse> {
  PaymentDetailResponse? paymentDetailResponse;

  PaymentDetailState();

  /// Loading state
  PaymentDetailState.loading() : super.loading();

  /// Completed state
  PaymentDetailState.completed(PaymentDetailResponse paymentDetailResponse) : super.completed(data: paymentDetailResponse);

  /// Error state
  PaymentDetailState.error(
      dynamic exception, {
        this.paymentDetailResponse,
      }) : super.error(exception);
}