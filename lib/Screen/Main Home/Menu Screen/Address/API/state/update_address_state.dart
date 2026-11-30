import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/update_address_response.dart';
import '../../../../../../base/base_ui_state.dart';

class UpdateAddressState extends BaseUiState<UpdateAddressResponse> {
  UpdateAddressResponse? updateAddressResponse;

  UpdateAddressState();

  /// Loading state
  UpdateAddressState.loading() : super.loading();

  /// Completed state
  UpdateAddressState.completed(UpdateAddressResponse updateAddressResponse)
      : super.completed(data: updateAddressResponse);

  /// Error state
  UpdateAddressState.error(
      dynamic exception, {
        this.updateAddressResponse,
      }) : super.error(exception);
}
