import '../../../../../../base/base_ui_state.dart';
import '../entity/delete_address_response.dart';

class DeleteAddressState extends BaseUiState<DeleteAddressResponse> {
  DeleteAddressResponse? deleteAddressResponse;

  DeleteAddressState();

  /// Loading state
  DeleteAddressState.loading() : super.loading();

  /// Completed state
  DeleteAddressState.completed(DeleteAddressResponse deleteAddressResponse)
      : super.completed(data: deleteAddressResponse);

  /// Error state
  DeleteAddressState.error(
      dynamic exception, {
        this.deleteAddressResponse,
      }) : super.error(exception);
}
