
import 'package:milk_basket/Screen/SignUp/Api/signup_ds.dart';
import 'package:milk_basket/Screen/SignUp/Api/signup_request.dart';
import 'package:milk_basket/Screen/SignUp/Api/signup_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';

class SignupBloc extends BaseBloc {
  final _signupDS = SignupDS();

  final signupState = PublishSubject<SignupState>();

  void signupDS({required SignUpRequest signupRequest, required userRole}) {
    final result = _signupDS
        .signupDS(signupRequest: signupRequest,userRole: userRole)
        .map((data) => SignupState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SignupState.error(error);
    }).startWith(SignupState.loading());
    result.listen((event) {
      if (event.isError()) {
        signupState.add(SignupState.error(
          event.error,
          signupResponse: event.data,
        ));
      } else {
        signupState.add(event);
      }
    });
  }

  @override
  void dispose() {
    signupState.close();

    super.dispose();
  }
}
