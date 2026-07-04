
import 'package:clean_arch/feature/home/domain/entities/category_entity.dart';
import 'package:clean_arch/feature/home/domain/reposatery/home_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCategoriesUsecase {
  HomeRepo homeRepo;
  GetCategoriesUsecase(this.homeRepo);

  Future<List<CategoryEntity>> call() async {
   final List<CategoryEntity> listofCategory = await homeRepo.getCategory();
    return listofCategory;
  }
}
