class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int reviewCount;
  final String brand;
  final int stock;
  final String thumbnail;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.brand,
    required this.stock,
    required this.thumbnail,
  });

  bool get isInStock => stock > 0;
}
