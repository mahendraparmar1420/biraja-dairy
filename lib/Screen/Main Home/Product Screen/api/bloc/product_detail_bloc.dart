import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';
import '../ds/product_detail_ds.dart';
import '../state/product_detail_state.dart';

class ProductDetailBloc extends BaseBloc {
  final _productDetailDS = ProductDetailDs();

  final productDetailDataState = PublishSubject<ProductDetailState>();

  void productDetailDataDS(
      {
        required String productId,
      }) {
    final result = _productDetailDS
        .productDetailDS(
      productId: productId,
    )
        .map((data) => ProductDetailState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProductDetailState.error(error);
    }).startWith(ProductDetailState.loading());
    result.listen((event) {
      if (event.isError()) {
        productDetailDataState.add(ProductDetailState.error(
          event.error,
          productDetailResponse:  event.data,
        ));
      } else {
        productDetailDataState.add(event);
      }
    });
  }

  @override
  void dispose() {
    productDetailDataState.close();
    super.dispose();
  }
}
