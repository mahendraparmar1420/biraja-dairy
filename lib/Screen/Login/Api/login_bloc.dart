import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import 'login_ds.dart';
import 'login_request.dart';
import 'login_state.dart';

class LoginBloc extends BaseBloc {
  final _loginDS = LoginDS();

  final loginState = PublishSubject<LoginState>();

  void loginDS({required LoginRequest loginRequest,required userRole}) {
    final result = _loginDS
        .loginDS(loginRequest: loginRequest,userRole: userRole)
        .map((data) => LoginState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return LoginState.error(error);
    }).startWith(LoginState.loading());
    result.listen((event) {
      if (event.isError()) {
        loginState.add(LoginState.error(
          event.error,
          loginResponse: event.data,
        ));
      } else {
        loginState.add(event);
      }
    });
  }

  @override
  void dispose() {
    loginState.close();

    super.dispose();
  }
}
