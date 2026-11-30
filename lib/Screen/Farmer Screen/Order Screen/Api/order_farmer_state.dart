import '../../../../../../base/base_ui_state.dart';
import 'order_farmer_response.dart';


class FarmerOrderState extends BaseUiState<FarmerOrderResponse> {
  FarmerOrderResponse? farmerOrderResponse;

  FarmerOrderState();

  /// Loading state
  FarmerOrderState.loading() : super.loading();

  /// Completed state
  FarmerOrderState.completed(FarmerOrderResponse farmerOrderResponse) : super.completed(data: farmerOrderResponse);

  /// Error state
  FarmerOrderState.error(
      dynamic exception, {
        this.farmerOrderResponse,
      }) : super.error(exception);
}