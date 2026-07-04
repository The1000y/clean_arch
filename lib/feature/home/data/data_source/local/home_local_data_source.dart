import 'package:clean_arch/feature/home/domain/entities/product_entity.dart';

abstract class HomeLocalDataSource {
  Future<List<ProductEntity>> getproduct();
  Future<List<String>> getCategory();
}
