import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/ds/add_address_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/state/add_address_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/show_Product_ds.dart';
import '../entity/show_Product_request.dart';
import '../state/show_Product_state.dart';

class ShowProductBloc extends BaseBloc {
  final _showProductDs = ShowProductDS();

  final showProductState = PublishSubject<ShowProductState>();

  void showProductDs() {
    final result = _showProductDs.showProductDs()
        .map((data) => ShowProductState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ShowProductState.error(error);
    }).startWith(ShowProductState.loading());

    result.listen((event) {
      if (event.isError()) {
        showProductState.add(ShowProductState.error(
            event.error, showProductResponse:  event.showProductResponse));
      } else {
        showProductState.add(event);
      }
    });
  }
}