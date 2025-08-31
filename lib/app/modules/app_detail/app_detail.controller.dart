import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav/app/models/app_item.model.dart';
import 'package:get/get.dart';

class AppDetailController extends GetxController {
  late AppItem app;
  final _isInstalled = false.obs;
  bool get isInstalled => _isInstalled.value;

  @override
  void onInit() {
    app = Get.arguments as AppItem;
    super.onInit();
  }

  @override
  void onReady() {
    _checkInstallStatus();
    super.onReady();
  }

  void _checkInstallStatus() {
    _isInstalled.value = app.id == 'line' || app.id == 'facebook';
  }

  void installApp() {
    if (isInstalled) {
      Get.snackbar(
        'เปิดแอป',
        'กำลังเปิด ${app.name}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      _isInstalled.value = true;
      Get.snackbar(
        'ติดตั้งสำเร็จ',
        '${app.name} ติดตั้งเรียบร้อยแล้ว',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  void uninstallApp() {
    _isInstalled.value = false;
    Get.snackbar(
      'ถอนการติดตั้ง',
      '${app.name} ถูกถอนการติดตั้งแล้ว',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
