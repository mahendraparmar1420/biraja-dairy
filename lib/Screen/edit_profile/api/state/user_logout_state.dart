import '../../../../../../base/base_ui_state.dart';
import '../entity/user_logout_response.dart';

class UserLogoutState extends BaseUiState<UserLogOutResponse> {
  UserLogOutResponse? userLogOutResponse;

  UserLogoutState();

  /// Loading state
  UserLogoutState.loading() : super.loading();

  /// Completed state
  UserLogoutState.completed(UserLogOutResponse userLogOutResponse) : super.completed(data: userLogOutResponse);

  /// Error state
  UserLogoutState.error(
      dynamic exception, {
        this.userLogOutResponse,
      }) : super.error(exception);
}