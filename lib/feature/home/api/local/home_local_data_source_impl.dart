import 'package:clean_arch/feature/home/data/data_source/local/home_local_data_source.dart';
import 'package:clean_arch/feature/home/domain/entities/product_entity.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeLocalDataSource)
class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  Future<List<String>> getCategory() {
    // TODO: implement getCategory
    throw UnimplementedError();
  }

  @override
  Future<List<ProductEntity>> getproduct() {
    // TODO: implement getproduct
    throw UnimplementedError();
  }
}
