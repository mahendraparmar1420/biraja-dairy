import 'package:rxdart/rxdart.dart';
import '../../../../../../base/base_bloc.dart';
import '../ds/banner_list_ds.dart';
import '../state/banner_list_state.dart';

class BannerListBloc extends BaseBloc {
  final _bannerListDs = BannerListDS();

  final bannerListState = PublishSubject<BannerListState>();
  void bannerListView() {
    final result = _bannerListDs.bannerListDS()
        .map((data) => BannerListState.completed(data))
        .onErrorReturnWith((error, stackTrace) {
      return BannerListState.error(error);
    }).startWith(BannerListState.loading());
    result.listen((event) {
      if (event.isError()) {
        bannerListState.add(BannerListState.error(event.error, bannerListResponse:  event.bannerListResponse));
      } else {
      bannerListState.add(event);
      }
    });
  }

  @override
  void dispose() {
    bannerListState.close();
    super.dispose();
  }
}