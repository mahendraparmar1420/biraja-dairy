import '../../../../../../base/base_ui_state.dart';
import 'FarmerEditprofile_response.dart';

class FarmerEditProfileState extends BaseUiState<FarmerEditProfileResponse> {
  FarmerEditProfileResponse? farmerEditProfileResponse;

  FarmerEditProfileState();

  /// Loading state
  FarmerEditProfileState.loading() : super.loading();

  /// Completed state
  FarmerEditProfileState.completed(FarmerEditProfileResponse farmerEditProfileResponse)
      : super.completed(data: farmerEditProfileResponse);

  /// Error state
  FarmerEditProfileState.error(
    dynamic exception, {
    this.farmerEditProfileResponse,
  }) : super.error(exception);
}
