import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import 'farmer_logout_ds.dart';
import 'farmer_logout_ds.dart';
import 'farmer_logout_state.dart';


class FarmerLogoutBloc extends BaseBloc {
  final _farmerLogoutDs = FarmerLogoutDS();

  final farmerLogoutState = PublishSubject<FarmerLogoutState>();

  void farmerLogout() {
    final result = _farmerLogoutDs.farmerLogoutDS()
        .map((data) => FarmerLogoutState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FarmerLogoutState.error(error);
    }).startWith(FarmerLogoutState.loading());

    result.listen((event) {
      if (event.isError()) {
        farmerLogoutState.add(FarmerLogoutState.error(event.error, farmerLogOutResponse:  event.farmerLogOutResponse));
      } else {
        farmerLogoutState.add(event);
      }
    });
  }

  @override
  void dispose() {
    farmerLogoutState.close();
    super.dispose();
  }
}