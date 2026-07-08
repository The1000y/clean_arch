import 'dart:developer';

import 'package:clean_arch/config/base_responce/base_responce.dart';
import 'package:clean_arch/feature/home/domain/entities/category_entity.dart';
import 'package:clean_arch/feature/home/domain/entities/product_entity.dart';
import 'package:clean_arch/feature/home/domain/usecases/get_categories_usecase.dart';
import 'package:clean_arch/feature/home/domain/usecases/get_products_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeViewModel {
  final GetCategoriesUsecase getCategoriesUsecase;
  final GetProductsUsecase getProductsUsecase;
  HomeViewModel(this.getCategoriesUsecase, this.getProductsUsecase);

  void getCategory() async {
    log("---------------------------------------------");
    log("getCategory called", name: "Home ViewModel");
    List<CategoryEntity> listofCategory = await getCategoriesUsecase.call();
    for (var element in listofCategory) {
      log(element.toString(), name: "Home ViewModel category");
    }
  }

  void getProduct() async {
    {
      log("getProduct called", name: "Home ViewModel");
      BaseResponce<List<ProductEntity>> myResponce = await getProductsUsecase
          .call();

      switch (myResponce) {
        case SuccessResponce<List<ProductEntity>>():
          for (var element in myResponce.data) {
            log(element.toString(), name: "Home ViewModel product");
          }
          break;
        case ErrorResponce<List<ProductEntity>>():
          log(myResponce.errorMessage, name: "ERROR MESSAGE");
          break;
      }
    }
  }
}
