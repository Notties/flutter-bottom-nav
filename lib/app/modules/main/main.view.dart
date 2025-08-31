import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav/app/modules/home/home.view.dart';
import 'package:flutter_bottom_nav/app/modules/movies/movies.view.dart';
import 'package:flutter_bottom_nav/app/modules/search/search.view.dart';
import 'package:get/get.dart';
import 'main.controller.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainController>();

    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        onPageChanged: controller.onPageChanged,
        children: const [HomePageView(), SearchPageView(), MoviesPageView()],
      ),
      bottomNavigationBar: Obx(() {
        return BottomNavigationBar(
          currentIndex: controller.currentIndex,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: List.generate(controller.navItems.length, (i) {
            final item = controller.navItems[i];
            final isSelected = controller.currentIndex == i;
            return BottomNavigationBarItem(
              icon: Icon(isSelected ? item.activeIcon : item.icon),
              label: item.label,
            );
          }),
        );
      }),
    );
  }
}
