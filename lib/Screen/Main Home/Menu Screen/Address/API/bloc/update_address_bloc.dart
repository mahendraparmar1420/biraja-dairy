import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/update_address_ds.dart';
import '../entity/update_address_request.dart';
import '../state/update_address_state.dart';

class UpdateAddressBloc extends BaseBloc {
  final _updateAddressDs = UpdateAddressDS();

  final updateAddressState = PublishSubject<UpdateAddressState>();

  void updateAddressDs({required UpdateAddressRequest updateAddressRequest}) {
    final result = _updateAddressDs.updateAddressDs(updateAddressRequest: updateAddressRequest)
        .map((data) => UpdateAddressState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UpdateAddressState.error(error);
    }).startWith(UpdateAddressState.loading());

    result.listen((event) {
      if (event.isError()) {
        updateAddressState.add(UpdateAddressState.error(
            event.error, updateAddressResponse:  event.updateAddressResponse));
      } else {
        updateAddressState.add(event);
      }
    });
  }
}