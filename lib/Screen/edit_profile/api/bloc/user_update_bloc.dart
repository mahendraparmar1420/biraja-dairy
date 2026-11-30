import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/user_update_ds.dart';
import '../entity/user_update_request.dart';
import '../state/user_update_state.dart';

class UserEditProfileBloc extends BaseBloc {
  final _userEditProfileDS = UserEditProfileDs();

  final userEditProfileState = PublishSubject<UserEditProfileState>();

  void userEditProfileDS({required UserEditProfileRequest editProfileRequest}) {
    final result = _userEditProfileDS
        .userEditProfileDS(userEditProfileRequest:  editProfileRequest)
        .map((data) => UserEditProfileState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UserEditProfileState.error(error);
    }).startWith(UserEditProfileState.loading());
    result.listen((event) {
      if (event.isError()) {
        userEditProfileState.add(UserEditProfileState.error(
          event.error,
          userEditProfileResponse:  event.data,
        ));
      } else {
        userEditProfileState.add(event);
      }
    });
  }

  @override
  void dispose() {
    userEditProfileState.close();
    super.dispose();
  }
}
