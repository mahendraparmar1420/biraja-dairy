import '../../../../../../base/base_ui_state.dart';
import '../entity/delete_product_response.dart';

class DeleteProductState extends BaseUiState<DeleteProductResponse> {
  DeleteProductResponse? deleteProductResponse;

  DeleteProductState();

  /// Loading state
  DeleteProductState.loading() : super.loading();

  /// Completed state
  DeleteProductState.completed(DeleteProductResponse deleteProductResponse)
      : super.completed(data: deleteProductResponse);

  /// Error state
  DeleteProductState.error(
      dynamic exception, {
        this.deleteProductResponse,
      }) : super.error(exception);
}
