// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/home/api/client/home_api_client.dart' as _i952;
import '../../feature/home/api/local/home_local_data_source_impl.dart'
    as _i1003;
import '../../feature/home/api/remot/home_remot_data_source_impl.dart' as _i607;
import '../../feature/home/data/data_source/local/home_local_data_source.dart'
    as _i718;
import '../../feature/home/data/data_source/remot/home_remot_data_source.dart'
    as _i951;
import '../../feature/home/data/repo_implementation/home_rep_impl.dart' as _i49;
import '../../feature/home/domain/reposatery/home_repo.dart' as _i982;
import '../../feature/home/domain/usecases/get_categories_usecase.dart'
    as _i214;
import '../../feature/home/domain/usecases/get_products_usecase.dart' as _i648;
import '../../feature/home/presentation/view_model/home_view_model.dart'
    as _i60;
import '../dio/dio_module.dart' as _i977;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio);
    gh.singleton<_i952.HomeApiClient>(
      () => _i952.HomeApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i718.HomeLocalDataSource>(
      () => _i1003.HomeLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i951.HomeRemotDataSource>(
      () => _i607.HomeRemotDataSourceImpl(gh<_i952.HomeApiClient>()),
    );
    gh.lazySingleton<_i982.HomeRepo>(
      () => _i49.HomeRepImpl(
        gh<_i951.HomeRemotDataSource>(),
        gh<_i718.HomeLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i214.GetCategoriesUsecase>(
      () => _i214.GetCategoriesUsecase(gh<_i982.HomeRepo>()),
    );
    gh.lazySingleton<_i648.GetProductsUsecase>(
      () => _i648.GetProductsUsecase(gh<_i982.HomeRepo>()),
    );
    gh.factory<_i60.HomeViewModel>(
      () => _i60.HomeViewModel(
        gh<_i214.GetCategoriesUsecase>(),
        gh<_i648.GetProductsUsecase>(),
      ),
    );
    return this;
  }
}

class _$DioModule extends _i977.DioModule {}
