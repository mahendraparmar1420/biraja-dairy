import '../../../../../../base/base_ui_state.dart';
import 'master_Product_response.dart';

class MasterProductListState extends BaseUiState<MasterProductListResponse> {
  MasterProductListResponse? masterProductListResponse;

  MasterProductListState();

  /// Loading state
  MasterProductListState.loading() : super.loading();

  /// Completed state
  MasterProductListState.completed(MasterProductListResponse cityListResponse)
      : super.completed(data: cityListResponse);

  /// Error state
  MasterProductListState.error(
    dynamic exception, {
    this.masterProductListResponse,
  }) : super.error(exception);
}
