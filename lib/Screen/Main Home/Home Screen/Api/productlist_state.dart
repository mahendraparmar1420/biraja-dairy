
import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/Api/productlist_response.dart';

import '../../../../../base/base_ui_state.dart';

class ProductListState extends BaseUiState<ProductListResponse> {
  ProductListResponse? productListResponse;

  ProductListState();

  /// Loading state
  ProductListState.loading() : super.loading();

  /// Completed state
  ProductListState.completed(ProductListResponse productListResponse)
      : super.completed(data: productListResponse);

  /// Error state
  ProductListState.error(
      dynamic exception, {
        this.productListResponse,
      }) : super.error(exception);
}
