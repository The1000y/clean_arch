import 'package:clean_arch/core/constances/api_strings/api_strings.dart';
import 'package:clean_arch/feature/home/data/model/category_responce.dart';
import 'package:clean_arch/feature/home/data/model/products_responce.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'home_api_client.g.dart';


//dio issue
//model issue

@singleton
@RestApi()

abstract class HomeApiClient {
  @factoryMethod
  factory HomeApiClient(Dio dio) = _HomeApiClient;

  @GET(ApiStrings.getProductsEndPoint)
  Future<ProductsResponce> getProducts();

  @GET(ApiStrings.getCategoryEndPoint)
  Future<CategoryResponce> getCategory();
}
