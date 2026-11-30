import '../../../../../../base/base_ui_state.dart';
import '../entity/show_Product_response.dart';

class ShowProductState extends BaseUiState<ShowProductResponse> {
  ShowProductResponse? showProductResponse;

  ShowProductState();

  /// Loading state
  ShowProductState.loading() : super.loading();

  /// Completed state
  ShowProductState.completed(ShowProductResponse showProductResponse)
      : super.completed(data: showProductResponse);

  /// Error state
  ShowProductState.error(
      dynamic exception, {
        this.showProductResponse,
      }) : super.error(exception);
}
