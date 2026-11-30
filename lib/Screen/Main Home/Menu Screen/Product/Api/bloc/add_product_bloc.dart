import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/add_product_ds.dart';
import '../entity/add_product_request.dart';
import '../state/add_product_state.dart';

class AddProductBloc extends BaseBloc {
  final _addProductDs = AddProductDS();

  final addProductState = PublishSubject<AddProductState>();

  void addProductDs({required AddProductRequest addProductRequest}) {
    final result = _addProductDs.addProductDs(addProductRequest: addProductRequest)
        .map((data) => AddProductState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return AddProductState.error(error);
    }).startWith(AddProductState.loading());

    result.listen((event) {
      if (event.isError()) {
        addProductState.add(AddProductState.error(
            event.error, addProductResponse:  event.addProductResponse));
      } else {
        addProductState.add(event);
      }
    });
  }
}