import '../../../../../../base/base_ui_state.dart';
import '../entity/show_Product_response.dart';
import '../entity/unit_response.dart';

class UnitState extends BaseUiState<UnitResponse> {
  UnitResponse? unitResponse;

  UnitState();

  /// Loading state
  UnitState.loading() : super.loading();

  /// Completed state
  UnitState.completed(UnitResponse unitResponse)
      : super.completed(data: unitResponse);

  /// Error state
  UnitState.error(
      dynamic exception, {
        this.unitResponse,
      }) : super.error(exception);
}
