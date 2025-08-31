import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_detail.controller.dart';

class AppDetailView extends StatelessWidget {
  const AppDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppDetailController>();

    return Scaffold(
      appBar: AppBar(title: Text(c.app.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.apps, size: 32, color: Colors.blue),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.app.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(c.app.developer),
                      Text(
                        '★ ${c.app.rating} • ${c.app.downloads} • ${c.app.price}',
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => ElevatedButton(
                    onPressed: c.isInstalled ? c.installApp : c.installApp,
                    child: Text(c.isInstalled ? 'เปิด' : 'ติดตั้ง'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(c.app.description),
            const SizedBox(height: 12),
            const Text(
              'คุณสมบัติ',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...c.app.features.map((f) => Text('• $f')),
            const Spacer(),
            if (c.isInstalled)
              ElevatedButton(
                onPressed: c.uninstallApp,
                child: const Text('ถอนการติดตั้ง'),
              ),
          ],
        ),
      ),
    );
  }
}
