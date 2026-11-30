import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/ProductlistApi/viewProductList_ds.dart';
import 'package:milk_basket/Screen/Main%20Home/Product%20Screen/ProductlistApi/viewProductList_state.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../base/base_bloc.dart';

class ViewProductListBloc extends BaseBloc {
  final _viewProductListDS = ViewProductListDs();

  final viewProductListState = PublishSubject<ViewProductListState>();

  void viewProductListDS(
      {
     //   String? screenName,
       required String masterProductId,
        // required String productId,
      }) {
    final result = _viewProductListDS
        .viewProductListDS(
      // screenName: screenName,
            masterProductId: masterProductId,
      // productId: productId,
        )
        .map((data) => ViewProductListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return ViewProductListState.error(error);
    }).startWith(ViewProductListState.loading());
    result.listen((event) {
      if (event.isError()) {
        viewProductListState.add(ViewProductListState.error(
          event.error,
          viewProductListResponse: event.data,
        ));
      } else {
        viewProductListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    viewProductListState.close();
    super.dispose();
  }
}
