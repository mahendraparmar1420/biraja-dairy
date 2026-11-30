import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/city_list_ds.dart';
import '../state/city_list_state.dart';


class CityListBloc extends BaseBloc {
  final _cityListDs = CityListDS();
  final cityListState = PublishSubject<CityListState>();
  void cityListView() {
    final result = _cityListDs.cityListDS()
        .map((data) => CityListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return CityListState.error(error);
    }).startWith(CityListState.loading());
    result.listen((event) {
      if (event.isError()) {
        cityListState.add(CityListState.error(event.error, cityListResponse:  event.cityListResponse));
      } else {
        cityListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    cityListState.close();
    super.dispose();
  }
}