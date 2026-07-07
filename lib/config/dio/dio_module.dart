import 'package:clean_arch/config/dio/dio_interceptor.dart';
import 'package:clean_arch/core/constances/api_strings/api_strings.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiStrings.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
    dio.interceptors.add(DioInterceptor());

    return dio;
  }
}
