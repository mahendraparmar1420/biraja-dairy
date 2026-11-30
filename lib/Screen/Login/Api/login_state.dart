
import '../../../../../base/base_ui_state.dart';
import '../../SignUp/Api/signup_response.dart';

class LoginState extends BaseUiState<SignUpResponse> {
  SignUpResponse? loginResponse;

  LoginState();

  /// Loading state
  LoginState.loading() : super.loading();

  /// Completed state
  LoginState.completed(SignUpResponse loginResponse)
      : super.completed(data: loginResponse);

  /// Error state
  LoginState.error(
      dynamic exception, {
        this.loginResponse,
      }) : super.error(exception);
}
