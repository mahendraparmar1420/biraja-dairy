import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import 'FarmerEditprofile_ds.dart';
import 'FarmerEditprofile_request.dart';
import 'FarmerEditprofile_state.dart';

class FarmerEditProfileBloc extends BaseBloc {
  final _farmerEditProfileDS = FarmerEditProfileDs();

  final farmerEditProfileState = PublishSubject<FarmerEditProfileState>();

  void FarmerEditProfileDS({required FarmerEditProfileRequest farmerEditProfileRequest}) {
    final result = _farmerEditProfileDS
        .farmerEditProfileDS(farmerEditProfileRequest: farmerEditProfileRequest)
        .map((data) => FarmerEditProfileState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FarmerEditProfileState.error(error);
    }).startWith(FarmerEditProfileState.loading());
    result.listen((event) {
      if (event.isError()) {
        farmerEditProfileState.add(FarmerEditProfileState.error(
          event.error,
          farmerEditProfileResponse: event.data,
        ));
      } else {
        farmerEditProfileState.add(event);
      }
    });
  }

  @override
  void dispose() {
    farmerEditProfileState.close();
    super.dispose();
  }
}
