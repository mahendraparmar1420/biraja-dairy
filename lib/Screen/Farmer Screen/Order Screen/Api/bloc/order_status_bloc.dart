


import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/order_status_ds.dart';
import '../entity/order_status_request.dart';
import '../state/order_status_state.dart';

class OrderStatusBloc extends BaseBloc {
  final _orderStatusDs = OrderStatusDS();

  final orderStatusState = PublishSubject<OrderStatusState>();

  void oderStatus({required OrderStatusRequest orderStatusRequest}) {
    final result = _orderStatusDs.orderStatusDS(orderStatusRequest: orderStatusRequest)
        .map((data) => OrderStatusState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderStatusState.error(error);
    }).startWith(OrderStatusState.loading());

    result.listen((event) {
      if (event.isError()) {
        orderStatusState.add(OrderStatusState.error(event.error, orderStatusResponse:   event.orderStatusResponse));
      } else {
        orderStatusState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderStatusState.close();
    super.dispose();
  }
}