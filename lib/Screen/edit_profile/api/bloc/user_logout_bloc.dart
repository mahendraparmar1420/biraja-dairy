import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/user_logout_ds.dart';
import '../state/user_logout_state.dart';

class UserLogoutBloc extends BaseBloc {
  final _userLogoutDs = UserLogoutDS();

  final userLogoutState = PublishSubject<UserLogoutState>();

  void userLogout() {
    final result = _userLogoutDs.userLogoutDS()
        .map((data) => UserLogoutState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserLogoutState.error(error);
    }).startWith(UserLogoutState.loading());

    result.listen((event) {
      if (event.isError()) {
        userLogoutState.add(UserLogoutState.error(event.error, userLogOutResponse:  event.userLogOutResponse));
      } else {
        userLogoutState.add(event);
      }
    });
  }

  @override
  void dispose() {
    userLogoutState.close();
    super.dispose();
  }
}