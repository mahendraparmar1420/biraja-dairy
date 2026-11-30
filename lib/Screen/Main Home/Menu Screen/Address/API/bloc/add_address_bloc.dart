import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/ds/add_address_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/state/add_address_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';

class AddAddressBloc extends BaseBloc {
  final _addAddressDs = AddAddressDS();

  final addAddressState = PublishSubject<AddAddressState>();

  void addAddressDs({required AddAddressRequest addAddressRequest}) {
    final result = _addAddressDs.addAddressDs(addAddressRequest: addAddressRequest)
        .map((data) => AddAddressState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return AddAddressState.error(error);
    }).startWith(AddAddressState.loading());

    result.listen((event) {
      if (event.isError()) {
        addAddressState.add(AddAddressState.error(
            event.error, addAddressResponse:  event.addAddressResponse));
      } else {
        addAddressState.add(event);
      }
    });
  }
}