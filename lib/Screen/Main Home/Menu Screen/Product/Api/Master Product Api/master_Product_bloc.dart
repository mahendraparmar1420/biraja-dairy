import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import 'master_Product_ds.dart';
import 'master_Product_state.dart';



class MasterProductLisBloc extends BaseBloc {
  final _masterProductListDs = MasterProductListDs();
  final masterProductListState = PublishSubject<MasterProductListState>();
  void masterProductView() {
    final result = _masterProductListDs.masterProductListDS()
        .map((data) => MasterProductListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return MasterProductListState.error(error);
    }).startWith(MasterProductListState.loading());
    result.listen((event) {
      if (event.isError()) {
        masterProductListState.add(MasterProductListState.error(event.error, masterProductListResponse:  event.masterProductListResponse));
      } else {
        masterProductListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    masterProductListState.close();
    super.dispose();
  }
}