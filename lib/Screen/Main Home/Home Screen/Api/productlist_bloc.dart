import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/Api/productlist_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/Api/productlist_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';

class ProductListBloc extends BaseBloc {
  final _ProductListDS = ProductListDs();

  final productListState = PublishSubject<ProductListState>();

  void ProductListDS(
      {required String limit, required String page,}) {
    final result = _ProductListDS
        .productListDS(limit: limit, page: page)
        .map((data) => ProductListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProductListState.error(error);
    }).startWith(ProductListState.loading());
    result.listen((event) {
      if (event.isError()) {
        productListState.add(ProductListState.error(
          event.error,
          productListResponse: event.data,
        ));
      } else {
        productListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    productListState.close();
    super.dispose();
  }
}
