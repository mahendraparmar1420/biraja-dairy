
import 'package:milk_basket/Screen/SignUp/Api/signup_response.dart';

import '../../../../../base/base_ui_state.dart';

class SignupState extends BaseUiState<SignUpResponse> {
  SignUpResponse? signupResponse;

  SignupState();

  /// Loading state
  SignupState.loading() : super.loading();

  /// Completed state
  SignupState.completed(SignUpResponse signupResponse)
      : super.completed(data: signupResponse);

  /// Error state
  SignupState.error(
      dynamic exception, {
        this.signupResponse,
      }) : super.error(exception);
}
