import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/delete_product_ds.dart';
import '../entity/delete_product_request.dart';
import '../state/delete_product_state.dart';

class DeleteProductBloc extends BaseBloc {
  final _deleteProductDs = DeleteProductDS();

  final deleteProductState = PublishSubject<DeleteProductState>();

  void deleteProductDs({required DeleteProductRequest deleteProductRequest}) {
    final result = _deleteProductDs.deleteProductDs(deleteProductRequest: deleteProductRequest)
        .map((data) => DeleteProductState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return DeleteProductState.error(error);
    }).startWith(DeleteProductState.loading());

    result.listen((event) {
      if (event.isError()) {
        deleteProductState.add(DeleteProductState.error(
            event.error, deleteProductResponse:  event.deleteProductResponse));
      } else {
        deleteProductState.add(event);
      }
    });
  }
}