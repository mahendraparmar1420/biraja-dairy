import '../../../../../../base/base_ui_state.dart';
import '../entity/view_all_address_response.dart';

class ViewAllAddressState extends BaseUiState<ViewAllAddressResponse> {
  ViewAllAddressResponse? viewAllAddressResponse;

  ViewAllAddressState();

  /// Loading state
  ViewAllAddressState.loading() : super.loading();

  /// Completed state
  ViewAllAddressState.completed(ViewAllAddressResponse viewAllAddressResponse) : super.completed(data: viewAllAddressResponse);

  /// Error state
  ViewAllAddressState.error(
      dynamic exception, {
        this.viewAllAddressResponse,
      }) : super.error(exception);
}