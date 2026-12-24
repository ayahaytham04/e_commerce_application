import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.rating,
    required super.reviewCount,
    required super.brand,
    required super.stock,
    required super.thumbnail,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final reviews = json['reviews'];
    final parsedReviews = reviews is List ? reviews.length : 0;

    final rawBrand = json['brand'] as String?;
    final brand = (rawBrand == null || rawBrand.trim().isEmpty)
        ? 'Generic'
        : rawBrand.trim();

    final images = json['images'];
    final fallbackImage = (images is List && images.isNotEmpty)
        ? images.first.toString()
        : '';

    return ProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? 'Untitled Product',
      description: (json['description'] as String?) ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: parsedReviews,
      brand: brand,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      thumbnail: (json['thumbnail'] as String?) ?? fallbackImage,
    );
  }

  Product toEntity() => this;
}
