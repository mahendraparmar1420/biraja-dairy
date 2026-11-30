import '../../../../../../base/base_ui_state.dart';
import '../entity/update_product_response.dart';

class UpdateProductState extends BaseUiState<UpdateProductResponse> {
  UpdateProductResponse? updateProductResponse;

  UpdateProductState();

  /// Loading state
  UpdateProductState.loading() : super.loading();

  /// Completed state
  UpdateProductState.completed(UpdateProductResponse updateAddressResponse)
      : super.completed(data: updateAddressResponse);

  /// Error state
  UpdateProductState.error(
      dynamic exception, {
        this.updateProductResponse,
      }) : super.error(exception);
}
