import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'movies.controller.dart';

class MoviesPageView extends StatelessWidget {
  const MoviesPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MoviesController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ภาพยนตร์'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        final movies = controller.movies;
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemCount: movies.length,
          itemBuilder: (_, i) {
            final m = movies[i];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.movie),
                title: Text(
                  m.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${m.genre} • ${m.duration} • ★ ${m.rating}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => controller.openMovieDetail(m),
              ),
            );
          },
        );
      }),
    );
  }
}
