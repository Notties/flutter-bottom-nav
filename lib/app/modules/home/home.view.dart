import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home.controller.dart';

class HomePageView extends StatelessWidget {
  const HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ยินดีต้อนรับสู่ Play Store',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('การใช้งานของคุณ'),
                        Obx(
                          () => Text(
                            'จำนวนครั้งที่เข้าชม: ${controller.counter}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: controller.increment,
                      child: const Text('เพิ่ม'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'เข้าถึงด่วน',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _quick(
                    'ค้นหาแอป',
                    Icons.search,
                    Colors.blue,
                    () => controller.navigateToTab(1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _quick(
                    'ภาพยนตร์',
                    Icons.movie,
                    Colors.red,
                    () => controller.navigateToTab(2),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'เคล็ดลับการใช้งาน',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.lightbulb, color: Colors.amber),
                        SizedBox(width: 8),
                        Text('Tip'),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text('• ปัดซ้าย-ขวาเพื่อเปลี่ยนหน้า'),
                    Text('• กดที่ bottom navigation bar'),
                    Text('• ใช้ปุ่มเข้าถึงด่วนด้านบน'),
                    Text('• กดที่แอป/ภาพยนตร์เพื่อดูรายละเอียด'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quick(String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
