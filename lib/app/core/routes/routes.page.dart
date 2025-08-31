import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav/app/modules/app_detail/app_detail.controller.dart';
import 'package:flutter_bottom_nav/app/modules/app_detail/app_detail.view.dart';
import 'package:flutter_bottom_nav/app/modules/main/main.binding.dart';
import 'package:flutter_bottom_nav/app/modules/main/main.view.dart';
import 'package:flutter_bottom_nav/app/modules/movie_detail/movie_detail.controller.dart';
import 'package:flutter_bottom_nav/app/modules/movie_detail/movie_detail.view.dart';
import 'package:get/get.dart';
import 'routes.path.dart';

class RoutePages {
  static final pages = <GetPage>[
    GetPage(
      name: RoutesPath.main,
      page: () => const MainView(),
      binding: MainBinding(),
    ),
    GetPage(
      name: RoutesPath.appDetail,
      page: () => const AppDetailView(),
      binding: BindingsBuilder(() {
        Get.put(AppDetailController());
      }),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    ),
    GetPage(
      name: RoutesPath.movieDetail,
      page: () => const MovieDetailView(),
      binding: BindingsBuilder(() {
        Get.put(MovieDetailController());
      }),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    ),
  ];
}
