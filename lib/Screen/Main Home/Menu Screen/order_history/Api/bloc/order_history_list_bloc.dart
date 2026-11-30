import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/order_history_list_ds.dart';
import '../state/order_history_list_state.dart';

class OrderHistoryListBloc extends BaseBloc {
  final _orderHistoryDs = OrderHistoryListDS();

  final orderHistoryListState = PublishSubject<OrderHistoryListState>();
  void orderHistory() {
    final result = _orderHistoryDs.orderHistoryDS()
        .map((data) => OrderHistoryListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return OrderHistoryListState.error(error);
    }).startWith(OrderHistoryListState.loading());
    result.listen((event) {
      if (event.isError()) {
        orderHistoryListState.add(OrderHistoryListState.error(event.error, orderHistoryListResponse: event.orderHistoryListResponse));
      } else {
        orderHistoryListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    orderHistoryListState.close();
    super.dispose();
  }
}