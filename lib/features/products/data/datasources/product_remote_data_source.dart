import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts({int limit = 100});
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  static const String _baseUrl = 'https://dummyjson.com';
  final http.Client _client;

  ProductRemoteDataSourceImpl({http.Client? client})
      : _client = client ?? http.Client();

  @override
  Future<List<ProductModel>> fetchProducts({int limit = 100}) async {
    final uri = Uri.parse('$_baseUrl/products?limit=$limit');
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load products (${response.statusCode})');
    }

    final Map<String, dynamic> decoded =
        jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> rawProducts =
        (decoded['products'] as List<dynamic>? ?? []);

    return rawProducts
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
