import 'package:dio/dio.dart';

class HandlingErrorBaseResponce {
   static String hadelingError(Exception error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.sendTimeout:
          return 'send timeout';
        case DioExceptionType.connectionTimeout:
          return 'connection timeout';
        case DioExceptionType.receiveTimeout:
          return 'receive timeout';
        case DioExceptionType.badCertificate:
          return 'bad certificate';
        case DioExceptionType.badResponse:
          return _handlingErrorofStatusCode(error.response?.statusCode);
        case DioExceptionType.cancel:
          return 'request cancelled';
        case DioExceptionType.connectionError:
          return 'connection error';
        case DioExceptionType.unknown:
          return 'unknown';
        case DioExceptionType.transformTimeout:
          return 'transform timeout';
      }
    } else {
      return 'something went wrong, pls try again';
    }
  }

  static String _handlingErrorofStatusCode(int? code) {
    switch (code) {
      case 400:
        return 'bad request';
      case 401:
        return 'unauthorized';
      case 403:
        return 'forbidden';
      case 404:
        return 'not found';
      case 500:
        return 'server error';
      case 502:
        return 'bad gateway';
      case 503:
        return 'service unavailable';
      case 504:
        return 'gateway timeout';
      default:
        return 'something went wrong, pls try again';
    }
  }



}