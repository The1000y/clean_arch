import 'dart:developer';

import 'package:dio/dio.dart';


class DioInterceptor extends Interceptor {
   @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {

  
    log("➡️ ${options.method} ${options.path}");
    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    log("✅ ${response.statusCode}");
    handler.next(response);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    switch (err.response?.statusCode) {
      case 400:
        log("Bad Request");
        break;

      case 401:
        log("Unauthorized");
        break;

      case 403:
        log("Forbidden");
        break;

      case 404:
        log("Not Found");
        break;

      case 500:
        log("Internal Server Error");
        break;

      default:
        log("Unknown Error");
    }

    handler.next(err);
  }
}