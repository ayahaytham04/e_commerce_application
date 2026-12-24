import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products_usecase.dart';

class ProductsController extends ChangeNotifier {
  final GetProductsUseCase getProductsUseCase;

  ProductsController(this.getProductsUseCase);

  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _filteredProducts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProductsOnce() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await getProductsUseCase();
      _allProducts = result;
      _filteredProducts = result;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      _filteredProducts = _allProducts;
    } else {
      _filteredProducts = _allProducts.where((product) {
        return product.title.toLowerCase().contains(normalized) ||
            product.brand.toLowerCase().contains(normalized);
      }).toList();
    }
    notifyListeners();
  }
}
