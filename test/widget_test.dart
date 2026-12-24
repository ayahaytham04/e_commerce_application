import 'package:flutter_test/flutter_test.dart';
import 'package:e_commerce_application/features/products/data/datasources/product_remote_data_source.dart';
import 'package:e_commerce_application/features/products/data/repositories/products_repository_impl.dart';
import 'package:e_commerce_application/features/products/domain/usecases/get_products_usecase.dart';
import 'package:e_commerce_application/features/products/presentation/controllers/products_controller.dart';
import 'package:e_commerce_application/main.dart';

void main() {
  testWidgets('ShoplyApp builds without crashing', (WidgetTester tester) async {
    final remoteDataSource = ProductRemoteDataSourceImpl();
    final repository = ProductsRepositoryImpl(remoteDataSource);
    final getProductsUseCase = GetProductsUseCase(repository);
    final controller = ProductsController(getProductsUseCase);

    await tester.pumpWidget(ShoplyApp(controller: controller));
    expect(find.text('Shoply'), findsOneWidget);
  });
}
