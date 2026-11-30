import '../../../../../base/base_ui_state.dart';
import '../entity/product_detail_response.dart';

class ProductDetailState extends BaseUiState<ProductDetailResponse> {
  ProductDetailResponse? productDetailResponse;

  ProductDetailState();

  /// Loading state
  ProductDetailState.loading() : super.loading();

  /// Completed state
  ProductDetailState.completed(ProductDetailResponse productDetailResponse)
      : super.completed(data: productDetailResponse);

  /// Error state
  ProductDetailState.error(
      dynamic exception, {
        this.productDetailResponse,
      }) : super.error(exception);
}
