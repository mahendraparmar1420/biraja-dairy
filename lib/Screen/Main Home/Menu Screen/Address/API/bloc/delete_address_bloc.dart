import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/delete_address_ds.dart';
import '../entity/delete_address_request.dart';
import '../state/delete_address_state.dart';

class DeleteAddressBloc extends BaseBloc {
  final _deleteAddressDs = DeleteAddressDS();

  final deleteAddressState = PublishSubject<DeleteAddressState>();

  void deleteAddressDs({required DeleteAddressRequest deleteAddressRequest}) {
    final result = _deleteAddressDs.deleteAddressDs(deleteAddressRequest: deleteAddressRequest)
        .map((data) => DeleteAddressState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DeleteAddressState.error(error);
    }).startWith(DeleteAddressState.loading());

    result.listen((event) {
      if (event.isError()) {
        deleteAddressState.add(DeleteAddressState.error(
            event.error, deleteAddressResponse:  event.deleteAddressResponse));
      } else {
        deleteAddressState.add(event);
      }
    });
  }
}