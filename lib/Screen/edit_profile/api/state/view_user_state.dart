import '../../../../../../base/base_ui_state.dart';
import '../entity/view_user_response.dart';

class ViewUserState extends BaseUiState<UserDetailResponse> {
  UserDetailResponse? userDetailResponse;

  ViewUserState();

  /// Loading state
  ViewUserState.loading() : super.loading();

  /// Completed state
  ViewUserState.completed(UserDetailResponse userDetailResponse) : super.completed(data: userDetailResponse);

  /// Error state
  ViewUserState.error(
      dynamic exception, {
        this.userDetailResponse,
      }) : super.error(exception);
}