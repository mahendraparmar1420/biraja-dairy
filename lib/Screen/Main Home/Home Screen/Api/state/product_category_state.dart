import '../../../../../../base/base_ui_state.dart';
import '../entity/product_category_reponse.dart';

class ProductCategoryListState extends BaseUiState<ProductCategoryListResponse> {
  ProductCategoryListResponse? productCategoryListResponse;

  ProductCategoryListState();

  /// Loading state
  ProductCategoryListState.loading() : super.loading();

  /// Completed state
  ProductCategoryListState.completed(ProductCategoryListResponse productCategoryListResponse) : super.completed(data: productCategoryListResponse);

  /// Error state
  ProductCategoryListState.error(
      dynamic exception, {
        this.productCategoryListResponse,
      }) : super.error(exception);
}