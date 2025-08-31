import 'package:flutter_bottom_nav/app/core/routes/routes.path.dart';
import 'package:flutter_bottom_nav/app/models/movie.model.dart';
import 'package:get/get.dart';

class MoviesController extends GetxController {
  final _movies = <Movie>[].obs;
  List<Movie> get movies => _movies;

  @override
  void onReady() {
    _loadMovies();
    super.onReady();
  }

  @override
  void onClose() {
    _movies.clear();
    super.onClose();
  }

  void _loadMovies() {
    _movies.value = [
      Movie(
        id: '1',
        title: 'Avatar: The Way of Water',
        genre: 'Sci-Fi',
        rating: 4.5,
        duration: '3 ชม. 12 นาที',
        year: '2022',
        description: 'ผจญภัยสุดตื่นตาในแพนโดรา',
        price: '₿149',
      ),
      Movie(
        id: '2',
        title: 'Top Gun: Maverick',
        genre: 'Action',
        rating: 4.7,
        duration: '2 ชม. 11 นาที',
        year: '2022',
        description: 'นักบินขับเครื่องบินรบ',
        price: '₿199',
      ),
      Movie(
        id: '3',
        title: 'Spider-Man: No Way Home',
        genre: 'Action',
        rating: 4.8,
        duration: '2 ชม. 28 นาที',
        year: '2021',
        description: 'สไปเดอร์แมนหลายจักรวาล',
        price: '₿129',
      ),
      Movie(
        id: '4',
        title: 'The Batman',
        genre: 'Action',
        rating: 4.3,
        duration: '2 ชม. 56 นาที',
        year: '2022',
        description: 'แบทแมนรุ่นใหม่',
        price: '₿159',
      ),
      Movie(
        id: '5',
        title: 'Doctor Strange 2',
        genre: 'Fantasy',
        rating: 4.2,
        duration: '2 ชม. 6 นาที',
        year: '2022',
        description: 'ผจญภัยข้ามมิติ',
        price: '₿139',
      ),
    ];
  }

  void openMovieDetail(Movie movie) {
    Get.toNamed(RoutesPath.movieDetail, arguments: movie);
  }
}
