
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/ProductlistApi/viewProductList_response.dart';

import '../../../../../base/base_ui_state.dart';

  class ViewProductListState extends BaseUiState<ViewProductListResponse> {
    ViewProductListResponse? viewProductListResponse;

  ViewProductListState();

  /// Loading state
  ViewProductListState.loading() : super.loading();

  /// Completed state
  ViewProductListState.completed(ViewProductListResponse viewProductListResponse)
      : super.completed(data: viewProductListResponse);

  /// Error state
  ViewProductListState.error(
      dynamic exception, {
        this.viewProductListResponse,
      }) : super.error(exception);
}
