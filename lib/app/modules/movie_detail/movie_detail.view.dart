import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'movie_detail.controller.dart';

class MovieDetailView extends StatelessWidget {
  const MovieDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<MovieDetailController>();

    return Scaffold(
      appBar: AppBar(title: Text(c.movie.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${c.movie.genre} • ${c.movie.year} • ${c.movie.duration}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              '★ ${c.movie.rating}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(c.movie.description),
            const Spacer(),
            Obx(
              () => ElevatedButton(
                onPressed: c.rentMovie,
                child: Text(c.isRented ? 'เล่นทันที' : 'เช่า ${c.movie.price}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
