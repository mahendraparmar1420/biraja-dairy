import '../../../../../../base/base_ui_state.dart';
import '../entity/banner_list_response.dart';

class BannerListState extends BaseUiState<BannerListResponse> {
  BannerListResponse? bannerListResponse;

  BannerListState();

  /// Loading state
  BannerListState.loading() : super.loading();

  /// Completed state
  BannerListState.completed(BannerListResponse bannerListResponse) : super.completed(data: bannerListResponse);

  /// Error state
  BannerListState.error(
      dynamic exception, {
        this.bannerListResponse,
      }) : super.error(exception);
}