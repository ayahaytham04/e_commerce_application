import '../entities/product.dart';
import '../repository/products_repository.dart';

class GetProductsUseCase {
  final ProductsRepository repository;

  const GetProductsUseCase(this.repository);

  Future<List<Product>> call({int limit = 100}) {
    return repository.getProducts(limit: limit);
  }
}
