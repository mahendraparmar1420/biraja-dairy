import '../../../../../../base/base_ui_state.dart';
import '../entity/city_list_response.dart';

class CityListState extends BaseUiState<ViewCityResponse> {
  ViewCityResponse? cityListResponse;

  CityListState();

  /// Loading state
  CityListState.loading() : super.loading();

  /// Completed state
  CityListState.completed(ViewCityResponse cityListResponse) : super.completed(data: cityListResponse);

  /// Error state
  CityListState.error(
      dynamic exception, {
        this.cityListResponse,
      }) : super.error(exception);
}