import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/api/ds/similar_product_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/api/entity/similar_product_request.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../state/similar_product_state.dart';

class SimilarProductListBloc extends BaseBloc {
  final _similarProductDs = SimilarProductListDS();

  final similarProductState = PublishSubject<SimilarProductState>();

  void similarProductDs({required SimilarProductRequest similarProductRequest}) {
    final result = _similarProductDs.similarProductDs(similarProductRequest: similarProductRequest)
        .map((data) => SimilarProductState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return SimilarProductState.error(error);
    }).startWith(SimilarProductState.loading());

    result.listen((event) {
      if (event.isError()) {
        similarProductState.add(SimilarProductState.error(
            event.error, similarProductListResponse:   event.similarProductListResponse));
      } else {
        similarProductState.add(event);
      }
    });
  }
}