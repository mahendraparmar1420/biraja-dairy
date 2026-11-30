///File name : image_carousel.dart
///Developer: Jigar Bhakhar
///Date: 3rd May 2023
///Purpose : Image Scroll view

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:milk_basket/Screen/Main%20Home/Home%20Screen/Api/bloc/banner_list_bloc.dart';
import 'package:milk_basket/Utils/app_utils.dart';
import '../Constraint/string_constraint.dart';
import '../Screen/Main Home/Home Screen/Api/entity/banner_list_response.dart';
import '../Utils/indicator_dot.dart';

class ImageCarousel extends StatefulWidget {
  const ImageCarousel({Key? key}) : super(key: key);

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  List<BannerList> bannerListData = [];
  BannerListBloc bannerListBloc = BannerListBloc();

  // bannerListDataListen() {
  //   print("GGGGGGGGGGGG");
  //   bannerListBloc.bannerListState.listen((value) async {
  //     print("B1");
  //     if (value.isCompleted()) {
  //       print("B2");
  //       if (value.data!.data!.isNotEmpty) {
  //         print("B3");
  //         for (int i = 0; i < value.data!.data!.length; i++) {
  //           bannerListData.add(value.data!.data![i]);
  //         }
  //       }
  //       if (mounted) {
  //         setState(() {});
  //       }
  //     } else {}
  //
  //     if (value.isError()) {
  //       print("B4");
  //       StringConstraint.somethingWrong.showToast(context);
  //     }
  //   });
  // }


  /// Banner View Listener
  bannerView() {
    bannerListBloc.bannerListState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.data!.isNotEmpty) {
          bannerListData = value.data!.data!;
          setState(() {});

        }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }});
  }

  @override
  void initState() {
    getAll();
    // TODO: implement initState
    super.initState();
  }

  getAll(){
    bannerListBloc.bannerListView();
    bannerView();
  }

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return AspectRatio(
      aspectRatio: 1.81,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          PageView.builder(
            itemCount: bannerListData.length,
            onPageChanged: (value) {
              setState(() {
                _currentIndex = value;
              });
            },
            itemBuilder: (context, index) => ClipRRect(
              borderRadius: BorderRadius.circular(size.height * 0.002),
              child: Image.network(bannerListData[index].bannerUrl.toString(),
                  fit: BoxFit.fill),
            ),
          ),
          Positioned(
            bottom: size.height * 0.01,
            right: size.width * 0.04,
            child: Row(
              children: List.generate(
                bannerListData.length,
                (index) => Padding(
                  padding: EdgeInsets.only(
                    left: size.width * 0.01,
                  ),
                  child: IndicatorDot(isActive: index == _currentIndex),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//
// /File name : image_carousel.dart
// /Developer: Jigar Bhakhar
// /Date: 3rd May 2023
// /Purpose : Image Scroll view
//
// import 'package:flutter/material.dart';
//
// import '../Constraint/list_constraint.dart';
// import '../Utils/indicator_dot.dart';
//
// class ImageCarousel extends StatefulWidget {
//   const ImageCarousel({Key? key}) : super(key: key);
//
//   @override
//   State<ImageCarousel> createState() => _ImageCarouselState();
// }
//
// class _ImageCarouselState extends State<ImageCarousel> {
//   int _currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return AspectRatio(
//       aspectRatio: 1.81,
//       child: Stack(
//         alignment: Alignment.bottomRight,
//         children: [
//           PageView.builder(
//             itemCount: ListConstraint.coverImage.length,
//             onPageChanged: (value) {
//               setState(() {
//                 _currentIndex = value;
//               });
//             },
//             itemBuilder: (context, index) => ClipRRect(
//               borderRadius: BorderRadius.circular(size.height * 0.002),
//               child: Image.asset(ListConstraint.coverImage[index],
//                   fit: BoxFit.fill),
//             ),
//           ),
//           Positioned(
//             bottom: size.height * 0.01,
//             right: size.width * 0.04,
//             child: Row(
//               children: List.generate(
//                 ListConstraint.coverImage.length,
//                     (index) => Padding(
//                   padding: EdgeInsets.only(
//                     left: size.width * 0.01,
//                   ),
//                   child: IndicatorDot(isActive: index == _currentIndex),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
