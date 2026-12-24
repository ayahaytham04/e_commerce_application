import '../../domain/entities/product.dart';
import '../../domain/repository/products_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductRemoteDataSource remoteDataSource;

  const ProductsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getProducts({int limit = 100}) async {
    final models = await remoteDataSource.fetchProducts(limit: limit);
    return models.map((model) => model.toEntity()).toList();
  }
}
