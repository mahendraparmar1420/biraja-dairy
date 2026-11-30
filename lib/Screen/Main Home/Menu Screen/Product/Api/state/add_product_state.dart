import '../../../../../../base/base_ui_state.dart';
import '../entity/add_product_response.dart';

class AddProductState extends BaseUiState<AddProductResponse> {
  AddProductResponse? addProductResponse;

  AddProductState();

  /// Loading state
  AddProductState.loading() : super.loading();

  /// Completed state
  AddProductState.completed(AddProductResponse addProductResponse)
      : super.completed(data: addProductResponse);

  /// Error state
  AddProductState.error(
      dynamic exception, {
        this.addProductResponse,
      }) : super.error(exception);
}
