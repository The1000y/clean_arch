import 'package:clean_arch/config/base_responce/base_responce.dart';
import 'package:clean_arch/feature/home/domain/entities/category_entity.dart';
import 'package:clean_arch/feature/home/domain/entities/product_entity.dart';


abstract class HomeRepo {
  Future<List<CategoryEntity>> getCategory();
  Future<BaseResponce<List<ProductEntity>>> getproduct();
}
