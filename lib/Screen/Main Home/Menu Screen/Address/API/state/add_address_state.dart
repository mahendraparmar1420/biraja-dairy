import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_response.dart';
import '../../../../../../base/base_ui_state.dart';

class AddAddressState extends BaseUiState<AddAddressResponse> {
  AddAddressResponse? addAddressResponse;

  AddAddressState();

  /// Loading state
  AddAddressState.loading() : super.loading();

  /// Completed state
  AddAddressState.completed(AddAddressResponse addAddressResponse)
      : super.completed(data: addAddressResponse);

  /// Error state
  AddAddressState.error(
      dynamic exception, {
        this.addAddressResponse,
      }) : super.error(exception);
}
