import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/view_user_ds.dart';
import '../state/view_user_state.dart';

class ViewUserBloc extends BaseBloc {
  final _viewUserDs = ViewUserDS();

  final viewUserState = PublishSubject<ViewUserState>();

  void viewUser() {
    final result = _viewUserDs.viewUserDS()
        .map((data) => ViewUserState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ViewUserState.error(error);
    }).startWith(ViewUserState.loading());

    result.listen((event) {
      if (event.isError()) {
        viewUserState.add(ViewUserState.error(event.error, userDetailResponse:  event.userDetailResponse));
      } else {
        viewUserState.add(event);
      }
    });
  }

  @override
  void dispose() {
    viewUserState.close();
    super.dispose();
  }
}