import 'package:clean_arch/feature/home/data/model/category_dto.dart';
import 'package:clean_arch/feature/home/data/model/product_dto.dart';

abstract class HomeRemotDataSource {
  Future<List<ProductDto>> getProducts();
  Future<List<CategoryDto>> getCategory();
}
