import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/product_category_ds.dart';
import '../state/product_category_state.dart';

class ProductCategoryListBloc extends BaseBloc {
  final _productCategoryDs = ProductCategoryListDS();

  final productListState = PublishSubject<ProductCategoryListState>();
  void productCategoryView() {
    final result = _productCategoryDs.productCategoryDS()
        .map((data) => ProductCategoryListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ProductCategoryListState.error(error);
    }).startWith(ProductCategoryListState.loading());
    result.listen((event) {
      if (event.isError()) {
        productListState.add(ProductCategoryListState.error(event.error, productCategoryListResponse:  event.productCategoryListResponse));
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