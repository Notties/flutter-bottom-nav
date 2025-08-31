class AppItem {
  final String id;
  final String name;
  final String developer;
  final String category;
  final double rating;
  final String downloads;
  final String price;
  final String description;
  final List<String> features;

  AppItem({
    required this.id,
    required this.name,
    required this.developer,
    required this.category,
    required this.rating,
    required this.downloads,
    required this.price,
    required this.description,
    required this.features,
  });
}
