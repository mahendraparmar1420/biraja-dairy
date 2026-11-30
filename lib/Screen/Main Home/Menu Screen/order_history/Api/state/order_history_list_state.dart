import '../../../../../../base/base_ui_state.dart';
import '../entity/order_history_list_response.dart';

class OrderHistoryListState extends BaseUiState<OrderHistoryListResponse> {
  OrderHistoryListResponse? orderHistoryListResponse;

  OrderHistoryListState();

  /// Loading state
  OrderHistoryListState.loading() : super.loading();

  /// Completed state
  OrderHistoryListState.completed(OrderHistoryListResponse orderHistoryListResponse)
      : super.completed(data: orderHistoryListResponse);

  /// Error state
  OrderHistoryListState.error(
      dynamic exception, {
        this.orderHistoryListResponse,
      }) : super.error(exception);
}