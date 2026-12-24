import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/products/data/datasources/product_remote_data_source.dart';
import 'features/products/data/repositories/products_repository_impl.dart';
import 'features/products/domain/usecases/get_products_usecase.dart';
import 'features/products/presentation/controllers/products_controller.dart';
import 'features/products/presentation/screens/products_screen.dart';

void main() {
  final remoteDataSource = ProductRemoteDataSourceImpl();
  final repository = ProductsRepositoryImpl(remoteDataSource);
  final getProductsUseCase = GetProductsUseCase(repository);
  final controller = ProductsController(getProductsUseCase)..loadProductsOnce();

  runApp(ShoplyApp(controller: controller));
}

class ShoplyApp extends StatelessWidget {
  final ProductsController controller;

  const ShoplyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shoply',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: ProductsScreen(controller: controller),
    );
  }
}
