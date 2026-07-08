import 'package:clean_arch/config/base_responce/base_responce.dart';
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
  Future<BaseResponce<List<ProductDto>>> getProducts() async {
    try {
      final productsResponce = await homeApiClient.getProducts();
      return SuccessResponce<List<ProductDto>>(productsResponce.data??[]);
    } on Exception catch (e) {
      return ErrorResponce<List<ProductDto>>(e);
    } 
  }
}
