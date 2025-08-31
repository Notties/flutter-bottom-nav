import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav/app/models/movie.model.dart';
import 'package:get/get.dart';

class MovieDetailController extends GetxController {
  late Movie movie;
  final _isRented = false.obs;
  bool get isRented => _isRented.value;

  @override
  void onInit() {
    movie = Get.arguments as Movie;
    super.onInit();
  }

  @override
  void onReady() {
    _checkRentStatus();
    super.onReady();
  }

  void _checkRentStatus() {
    _isRented.value = movie.id == '3';
  }

  void rentMovie() {
    if (isRented) {
      Get.snackbar(
        'เล่นภาพยนตร์',
        'กำลังเล่น ${movie.title}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      _isRented.value = true;
      Get.snackbar(
        'เช่าสำเร็จ',
        'เช่า ${movie.title} เรียบร้อยแล้ว',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }
}
