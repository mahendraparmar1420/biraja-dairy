import '../../../../../base/base_ui_state.dart';
import '../entity/order_status_response.dart';

class OrderStatusState extends BaseUiState<OrderStatusResponse> {
  OrderStatusResponse? orderStatusResponse;

  OrderStatusState();

  /// Loading state
  OrderStatusState.loading() : super.loading();

  /// Completed state
  OrderStatusState.completed(OrderStatusResponse orderStatusResponse) : super.completed(data: orderStatusResponse);

  /// Error state
  OrderStatusState.error(
      dynamic exception, {
        this.orderStatusResponse,
      }) : super.error(exception);
}