import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/update_product_ds.dart';
import '../entity/update_product_request.dart';
import '../state/update_product_state.dart';

class UpdateProductBloc extends BaseBloc {
  final _updateProductDs = UpdateProductDS();
  final updateProductState = PublishSubject<UpdateProductState>();

  void updateProductDs({required UpdateProductRequest updateProductRequest}) {
    final result = _updateProductDs.updateProductDs(updateProductRequest: updateProductRequest)
        .map((data) => UpdateProductState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return UpdateProductState.error(error);
    }).startWith(UpdateProductState.loading());

    result.listen((event) {
      if (event.isError()) {
        updateProductState.add(UpdateProductState.error(
            event.error, updateProductResponse:  event.updateProductResponse));
      } else {
        updateProductState.add(event);
      }
    });
  }
}