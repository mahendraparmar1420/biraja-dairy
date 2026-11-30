import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/ds/add_address_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/entity/add_address_request.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Address/API/state/add_address_state.dart';
import 'package:milk_basket/Screen/Main%20Home/Menu%20Screen/Product/Api/entity/unit_request.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/show_Product_ds.dart';
import '../ds/unit_ds.dart';
import '../entity/show_Product_request.dart';
import '../state/show_Product_state.dart';
import '../state/unit_state.dart';

class UnitBloc extends BaseBloc {
  final _unitDs = UnitDS();

  final unitState = PublishSubject<UnitState>();

  void unitDs(int unitId) {
    final result = _unitDs.unitDs(unitId)
        .map((data) => UnitState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UnitState.error(error);
    }).startWith(UnitState.loading());

    result.listen((event) {
      if (event.isError()) {
        unitState.add(UnitState.error(
            event.error, unitResponse:  event.unitResponse));
      } else {
        unitState.add(event);
      }
    });
  }
}
