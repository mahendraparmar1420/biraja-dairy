

import 'package:rxdart/rxdart.dart';

import '../../../../../base/base_bloc.dart';
import '../ds/order_user_status_ds.dart';
import '../entity/order_user_status_request.dart';
import '../state/order_user_status_state.dart';

// class OrderUserStatusBloc extends BaseBloc {
//   final _orderUserStatusDs = OrderUserStatusDS();
//
//   final orderUserStatusState = PublishSubject<OrderUserStatusState>();
//
//   void oderUserStatus({required OrderUserStatusRequest orderUserStatusRequest}) {
//     final result = _orderUserStatusDs.orderUserStatusDS(orderUserStatusRequest: orderUserStatusRequest)
//         .map((data) => OrderUserStatusState.completed(data))
//         .onErrorReturnWith((error, stackTrace) {
//       print("OrderStatusListener1---->${error}");
//       return OrderUserStatusState.error(error);
//     }).startWith(OrderUserStatusState.loading());
//
//     result.listen((event) {
//       print("OrderStatusListener2---->${event.error.toString()}");
//       if (event.isError()) {
//         orderUserStatusState.add(OrderUserStatusState.error(event.error, orderUserStatusResponse:   event.orderUserStatusResponse));
//       } else {
//         orderUserStatusState.add(event);
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     orderUserStatusState.close();
//     super.dispose();
//   }
// }








class OrderUserStatusBloc extends BaseBloc {
  final _orderUserStatusDs = OrderUserStatusDS();

  final orderUserStatusState = PublishSubject<OrderUserStatusState>();

  void oderUserStatus({required OrderUserStatusRequest orderUserStatusRequest}) {
    final result = _orderUserStatusDs
        .orderUserStatusDS(orderUserStatusRequest:   orderUserStatusRequest)
        .map((data) => OrderUserStatusState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderUserStatusState.error(error);
    }).startWith(OrderUserStatusState.loading());
    result.listen((event) {
      if (event.isError()) {
        orderUserStatusState.add(OrderUserStatusState.error(
          event.error,
          orderUserStatusResponse:  event.data,
        ));
      } else {
        orderUserStatusState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderUserStatusState.close();
    super.dispose();
  }
}
