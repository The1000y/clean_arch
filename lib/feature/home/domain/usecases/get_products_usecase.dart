import 'package:clean_arch/config/base_responce/base_responce.dart';
import 'package:clean_arch/feature/home/domain/entities/product_entity.dart';
import 'package:clean_arch/feature/home/domain/reposatery/home_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetProductsUsecase {
  HomeRepo homeRepo;
  GetProductsUsecase(this.homeRepo);
  Future<BaseResponce<List<ProductEntity>>> call() async {
    final BaseResponce<List<ProductEntity>> listProductEnitiy = await homeRepo.getproduct();
    return listProductEnitiy;
  }
}
