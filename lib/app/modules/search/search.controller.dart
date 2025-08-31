import 'package:flutter_bottom_nav/app/core/routes/routes.path.dart';
import 'package:flutter_bottom_nav/app/models/app_item.model.dart';
import 'package:get/get.dart';

class SearchController extends GetxController {
  final _searchText = ''.obs;
  String get searchText => _searchText.value;

  final _searchResults = <AppItem>[].obs;
  List<AppItem> get searchResults => _searchResults;

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  @override
  void onReady() {
    _loadPopularApps();
    super.onReady();
  }

  void search(String query) {
    _searchText.value = query;
    _isLoading.value = true;

    Future.delayed(const Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        _searchResults.value = [
          AppItem(
            id: '1',
            name: 'แอป $query Pro',
            developer: 'Developer Studio',
            category: 'เครื่องมือ',
            rating: 4.5,
            downloads: '1M+',
            price: 'ฟรี',
            description:
                'แอปพลิเคชันที่ดีที่สุดสำหรับ $query พร้อมฟีเจอร์ครบครัน',
            features: ['ใช้งานง่าย', 'ประสิทธิภาพสูง', 'อัปเดตประจำ'],
          ),
          AppItem(
            id: '2',
            name: '$query Master',
            developer: 'Tech Solutions',
            category: 'ผลิตภาพ',
            rating: 4.3,
            downloads: '500K+',
            price: '₿99',
            description: 'เครื่องมือขั้นสูงสำหรับจัดการ $query อย่างมืออาชีพ',
            features: ['ฟีเจอร์ครบครัน', 'ซิงค์คลาวด์', 'รองรับออฟไลน์'],
          ),
          AppItem(
            id: '3',
            name: 'Simple $query',
            developer: 'Indie Dev',
            category: 'ไลฟ์สไตล์',
            rating: 4.7,
            downloads: '2M+',
            price: 'ฟรี',
            description:
                'แอป $query ที่เรียบง่ายและใช้งานง่าย เหมาะสำหรับทุกคน',
            features: ['UI สวยงาม', 'ไม่มีโฆษณา', 'ประหยัดแบตเตอรี่'],
          ),
        ];
      } else {
        _loadPopularApps();
      }
      _isLoading.value = false;
    });
  }

  void _loadPopularApps() {
    _searchResults.value = [
      AppItem(
        id: 'tiktok',
        name: 'TikTok',
        developer: 'ByteDance',
        category: 'บันเทิง',
        rating: 4.4,
        downloads: '1B+',
        price: 'ฟรี',
        description: 'แพลตฟอร์มวิดีโอสั้นยอดนิยม',
        features: ['วิดีโอสั้น', 'เอฟเฟกต์', 'เพลงยอดนิยม'],
      ),
      AppItem(
        id: 'facebook',
        name: 'Facebook',
        developer: 'Meta',
        category: 'โซเชียล',
        rating: 4.2,
        downloads: '5B+',
        price: 'ฟรี',
        description: 'เชื่อมต่อเพื่อนและครอบครัว',
        features: ['โพสต์', 'แชท', 'ข่าวสาร'],
      ),
      AppItem(
        id: 'instagram',
        name: 'Instagram',
        developer: 'Meta',
        category: 'โซเชียล',
        rating: 4.5,
        downloads: '2B+',
        price: 'ฟรี',
        description: 'แชร์ภาพและวิดีโอ',
        features: ['Stories', 'Reels', 'IGTV'],
      ),
      AppItem(
        id: 'line',
        name: 'LINE',
        developer: 'LINE Corporation',
        category: 'การสื่อสาร',
        rating: 4.3,
        downloads: '1B+',
        price: 'ฟรี',
        description: 'แอปแชทและโทรฟรี',
        features: ['แชท', 'โทร', 'สติ๊กเกอร์'],
      ),
      AppItem(
        id: 'shopee',
        name: 'Shopee',
        developer: 'Shopee',
        category: 'ช้อปปิ้ง',
        rating: 4.6,
        downloads: '500M+',
        price: 'ฟรี',
        description: 'ช้อปปิ้งออนไลน์',
        features: ['ส่งฟรี', 'โปรเยอะ', 'COD'],
      ),
    ];
  }

  void openAppDetail(AppItem app) {
    Get.toNamed(RoutesPath.appDetail, arguments: app);
  }
}
