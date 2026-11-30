import '../../../../../../base/base_ui_state.dart';
import 'orderCreate_response.dart';

class OrderCreateState extends BaseUiState<OrderCreatResponse> {
  OrderCreatResponse? OrderCreateResponse;

  OrderCreateState();

  /// Loading state
  OrderCreateState.loading() : super.loading();

  /// Completed state
  OrderCreateState.completed(OrderCreatResponse stkRemarkResponse)
      : super.completed(data: stkRemarkResponse);

  /// Error state
  OrderCreateState.error(
    dynamic exception, {
    this.OrderCreateResponse,
  }) : super.error(exception);
}
