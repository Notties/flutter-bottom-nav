import 'package:flutter_bottom_nav/app/modules/home/home.controller.dart';
import 'package:flutter_bottom_nav/app/modules/movies/movies.controller.dart';
import 'package:flutter_bottom_nav/app/modules/search/search.controller.dart';
import 'package:get/get.dart';
import 'main.controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => SearchController(), fenix: true);
    Get.lazyPut(() => MoviesController(), fenix: true);
  }
}
