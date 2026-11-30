import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/Api/order_farmer_ds.dart';
import 'package:milk_basket/Screen/Farmer%20Screen/Order%20Screen/Api/order_farmer_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import 'order_farmer_request.dart';



class FarmerOrderBloc extends BaseBloc {
  final _farmerOrderDs = FarmerOrderDS();

  final farmerOrderState = PublishSubject<FarmerOrderState>();
  void farmerOrder({required FarmerOrderRequest farmerOrderRequest}) {
    final result = _farmerOrderDs.farmerOrderDS(farmerOrderRequest: farmerOrderRequest)
        .map((data) => FarmerOrderState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return FarmerOrderState.error(error);
    }).startWith(FarmerOrderState.loading());
    result.listen((event) {
      if (event.isError()) {
        farmerOrderState.add(FarmerOrderState.error(event.error, farmerOrderResponse:  event.farmerOrderResponse));
      } else {
        farmerOrderState.add(event);
      }
    });
  }

  @override
  void dispose() {
    farmerOrderState.close();
    super.dispose();
  }
}