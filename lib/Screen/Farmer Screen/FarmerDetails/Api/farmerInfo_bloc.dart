import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import 'farmerInfo_ds.dart';
import 'farmerInfo_request.dart';
import 'farmerInfo_state.dart';


class FarmerInfoBloc extends BaseBloc {
  final _farmerDs = FarmerInfoDS();

  final farmerState = PublishSubject<FarmerInfoState>();
  void farmerMe({required FarmerInfoRequest farmerInfoRequest}) {
    final result = _farmerDs.farmerDS(farmerInfoRequest: farmerInfoRequest)
        .map((data) => FarmerInfoState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FarmerInfoState.error(error);
    }).startWith(FarmerInfoState.loading());
    result.listen((event) {
      if (event.isError()) {
        farmerState.add(FarmerInfoState.error(event.error, farmerInfoResponse:  event.farmerInfoResponse));
      } else {
        farmerState.add(event);
      }
    });
  }

  @override
  void dispose() {
    farmerState.close();
    super.dispose();
  }
}






