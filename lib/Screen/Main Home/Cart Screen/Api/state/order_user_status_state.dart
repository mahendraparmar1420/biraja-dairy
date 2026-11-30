

import '../../../../../base/base_ui_state.dart';
import '../entity/order_user_status_response.dart';

class OrderUserStatusState extends BaseUiState<OrderUserStatusResponse> {
  OrderUserStatusResponse? orderUserStatusResponse;

  OrderUserStatusState();

  /// Loading state
  OrderUserStatusState.loading() : super.loading();

  /// Completed state
  OrderUserStatusState.completed(OrderUserStatusResponse orderUserStatusResponse) : super.completed(data: orderUserStatusResponse);

  /// Error state
  OrderUserStatusState.error(
      dynamic exception, {
        this.orderUserStatusResponse,
      }) : super.error(exception);
}