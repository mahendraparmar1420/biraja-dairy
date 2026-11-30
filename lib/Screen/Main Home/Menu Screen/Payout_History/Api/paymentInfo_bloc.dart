import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Payout_History/Api/paymentInfo_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Payout_History/Api/paymentInfo_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';

class PaymentDetailBloc extends BaseBloc {
  final _paymentDetailDs = PaymentDetailDS();

  final paymentDetailState = PublishSubject<PaymentDetailState>();

  void paymentdetail() {
    final result = _paymentDetailDs.paymentDetailDS()
        .map((data) => PaymentDetailState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return PaymentDetailState.error(error);
    }).startWith(PaymentDetailState.loading());

    result.listen((event) {
      if (event.isError()) {
        paymentDetailState.add(PaymentDetailState.error(event.error, paymentDetailResponse:  event.paymentDetailResponse));
      } else {
        paymentDetailState.add(event);
      }
    });
  }

  @override
  void dispose() {
    paymentDetailState.close();
    super.dispose();
  }
}