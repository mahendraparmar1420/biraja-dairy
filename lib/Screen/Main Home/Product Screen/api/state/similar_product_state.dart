import '../../../../../../base/base_ui_state.dart';
import '../entity/similar_product_reponse.dart';

class SimilarProductState extends BaseUiState<SimilarProductListResponse> {
  SimilarProductListResponse? similarProductListResponse;

  SimilarProductState();

  /// Loading state
  SimilarProductState.loading() : super.loading();

  /// Completed state
  SimilarProductState.completed(SimilarProductListResponse similarProductListResponse)
      : super.completed(data: similarProductListResponse);

  /// Error state
  SimilarProductState.error(
      dynamic exception, {
        this.similarProductListResponse,
      }) : super.error(exception);
}
