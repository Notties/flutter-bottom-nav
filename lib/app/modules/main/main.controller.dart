import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav/app/models/bottom_nav_item.model.dart';
import 'package:get/get.dart';

class MainController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;
  int? _targetIndex;

  late PageController pageController;

  final List<BottomNavItem> navItems = [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'หน้าหลัก',
    ),
    BottomNavItem(
      icon: Icons.search_outlined,
      activeIcon: Icons.search,
      label: 'ค้นหา',
    ),
    BottomNavItem(
      icon: Icons.local_movies_outlined,
      activeIcon: Icons.local_movies,
      label: 'ภาพยนตร์',
    ),
  ];

  @override
  void onInit() {
    pageController = PageController(initialPage: 0);
    super.onInit();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void changeTab(int index) {
    _targetIndex = index;
    _currentIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void onPageChanged(int index) {
    _currentIndex.value = index;

    final isSwipe = _targetIndex == null;
    final isTapArrived = _targetIndex != null && index == _targetIndex;

    if (isSwipe || isTapArrived) {
      _fireFocus(index);
      if (isTapArrived) {
        _targetIndex = null;
      }
    }
  }

  void _fireFocus(int index) {
    switch (index) {
      case 0:
        print("Home tab focused");
        // Get.find<HomeController>().onTabFocus();
        break;
      case 1:
        print("Search tab focused");
        // Get.find<SearchController>().onTabFocus();
        break;
      case 2:
        print("Movies tab focused");
        // Get.find<MoviesController>().onTabFocus();
        break;
    }
  }
}
