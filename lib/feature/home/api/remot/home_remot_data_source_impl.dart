import 'package:clean_arch/feature/home/api/client/home_api_client.dart';
import 'package:clean_arch/feature/home/data/data_source/remot/home_remot_data_source.dart';
import 'package:clean_arch/feature/home/data/model/category_dto.dart';
import 'package:clean_arch/feature/home/data/model/product_dto.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRemotDataSource)
class HomeRemotDataSourceImpl implements HomeRemotDataSource {
  final HomeApiClient homeApiClient;

  HomeRemotDataSourceImpl(this.homeApiClient);
  @override
  Future<List<CategoryDto>> getCategory() async {
    try {
      var response = await homeApiClient.getCategory();
      return response.data ?? [];
    } on Exception catch (e) {
      throw e;
    } catch (e) {
      throw e;
    }
  }

  @override
  Future<List<ProductDto>> getProducts() async {
    final productsResponce = await homeApiClient.getProducts();
    return productsResponce.data ?? [];
  }
}
