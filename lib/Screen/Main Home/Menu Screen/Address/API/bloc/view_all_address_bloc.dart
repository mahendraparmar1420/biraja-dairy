import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/ds/view_all_address_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/state/view_all_address_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';

class ViewAllAddressBloc extends BaseBloc {
  final _viewAllAddressDs = ViewAllAddressDS();

  final viewAllAddressState = PublishSubject<ViewAllAddressState>();

  void viewAllAddress() {
    final result = _viewAllAddressDs.viewAllAddressDS()
        .map((data) => ViewAllAddressState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ViewAllAddressState.error(error);
    }).startWith(ViewAllAddressState.loading());

    result.listen((event) {
      if (event.isError()) {
        viewAllAddressState.add(ViewAllAddressState.error(event.error, viewAllAddressResponse: event.viewAllAddressResponse));
      } else {
        viewAllAddressState.add(event);
      }
    });
  }

  @override
  void dispose() {
    viewAllAddressState.close();
    super.dispose();
  }
}