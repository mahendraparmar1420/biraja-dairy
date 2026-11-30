import '../../../../../../base/base_ui_state.dart';
import 'farmer_logout_response.dart';


class FarmerLogoutState extends BaseUiState<FarmerLogOutResponse> {
  FarmerLogOutResponse? farmerLogOutResponse;

  FarmerLogoutState();

  /// Loading state
  FarmerLogoutState.loading() : super.loading();

  /// Completed state
  FarmerLogoutState.completed(FarmerLogOutResponse farmerLogOutResponse) : super.completed(data: farmerLogOutResponse);

  /// Error state
  FarmerLogoutState.error(
      dynamic exception, {
        this.farmerLogOutResponse,
      }) : super.error(exception);
}