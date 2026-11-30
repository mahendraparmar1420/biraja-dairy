import '../../../../../../base/base_ui_state.dart';
import '../entity/user_update_response.dart';

class UserEditProfileState extends BaseUiState<UserEditProfileResponse> {
  UserEditProfileResponse? userEditProfileResponse;

  UserEditProfileState();

  /// Loading state
  UserEditProfileState.loading() : super.loading();

  /// Completed state
  UserEditProfileState.completed(UserEditProfileResponse userEditProfileResponse)
      : super.completed(data: userEditProfileResponse);

  /// Error state
  UserEditProfileState.error(
      dynamic exception, {
        this.userEditProfileResponse,
      }) : super.error(exception);
}
