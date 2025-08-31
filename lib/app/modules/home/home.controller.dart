import 'package:get/get.dart';
import '../main/main.controller.dart';

class HomeController extends GetxController {
  final _counter = 0.obs;
  int get counter => _counter.value;

  void increment() => _counter.value++;

  void navigateToTab(int index) {
    final main = Get.find<MainController>();
    main.changeTab(index);
  }
}
