import 'package:clean_arch/config/base_responce/base_responce.dart';
import 'package:clean_arch/feature/home/data/data_source/local/home_local_data_source.dart';
import 'package:clean_arch/feature/home/data/data_source/remot/home_remot_data_source.dart';
import 'package:clean_arch/feature/home/data/model/category_dto.dart';
import 'package:clean_arch/feature/home/data/model/product_dto.dart';
import 'package:clean_arch/feature/home/domain/entities/category_entity.dart';
import 'package:clean_arch/feature/home/domain/entities/product_entity.dart';
import 'package:clean_arch/feature/home/domain/reposatery/home_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRepo)
class HomeRepImpl implements HomeRepo {
  final HomeRemotDataSource homeRemotDataSource;
  final HomeLocalDataSource homeLocalDataSource;
  HomeRepImpl(this.homeRemotDataSource, this.homeLocalDataSource);
  @override
  Future<List<CategoryEntity>> getCategory() async {
    List<CategoryDto> categoryDtoList = await homeRemotDataSource.getCategory();
    List<CategoryEntity> categoryEntityList = categoryDtoList.map((element) {
      return element.toDomain();
    }).toList();
    return categoryEntityList;
  }

  @override
  Future<BaseResponce<List<ProductEntity>>> getproduct() async {
    //check conntection
    //CALL function
    //sucess , error
    //cache product dto list
    // convert product dto list to product entities list
    //return product entity
    BaseResponce<List<ProductDto>> productResponce = await homeRemotDataSource
        .getProducts();
    switch (productResponce) {
      case SuccessResponce<List<ProductDto>>():
        List<ProductEntity> productEntityList = productResponce.data.map((
          element,
        ) {
          return element.toDomain();
        }).toList();
        return SuccessResponce(productEntityList);

      case ErrorResponce<List<ProductDto>>():
        return ErrorResponce(productResponce.error);
    }
  }
}
