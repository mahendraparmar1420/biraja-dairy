import '../../../../../base/base_ui_state.dart';
import 'farmerInfo_response.dart';

class FarmerInfoState extends BaseUiState<FarmerInfoResponse> {
  FarmerInfoResponse? farmerInfoResponse;

  FarmerInfoState();

  /// Loading state
  FarmerInfoState.loading() : super.loading();

  /// Completed state
  FarmerInfoState.completed(FarmerInfoResponse farmerInfoResponse) : super.completed(data: farmerInfoResponse);

  /// Error state
  FarmerInfoState.error(
      dynamic exception, {
        this.farmerInfoResponse,
      }) : super.error(exception);
}

