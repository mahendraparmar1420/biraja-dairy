import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import 'orderCreate_ds.dart';
import 'orderCreate_request.dart';
import 'orderCreate_state.dart';

class OrderCreateBloc extends BaseBloc {
  final _orderCreateDS = OrderCreateDs();

  final orderCreateState = PublishSubject<OrderCreateState>();

  void createDS({required OrderCreateRequest orderCreateRequest}) {
    final result = _orderCreateDS
        .orderCreateDS(orderCreateRequest: orderCreateRequest)
        .map((data) => OrderCreateState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderCreateState.error(error);
    }).startWith(OrderCreateState.loading());
    result.listen((event) {
      if (event.isError()) {
        orderCreateState.add(OrderCreateState.error(
          event.error,
          OrderCreateResponse: event.data,
        ));
      } else {
        orderCreateState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderCreateState.close();
    super.dispose();
  }
}
