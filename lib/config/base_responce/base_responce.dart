import 'package:clean_arch/config/base_responce/handling_error.dart';


sealed class BaseResponce<T> {
  const BaseResponce();
}

class SuccessResponce<T> extends BaseResponce<T> {
  final T data;
  SuccessResponce(this.data);
}

class ErrorResponce<T> extends BaseResponce<T> {
  final Exception error;
  final String errorMessage;
  ErrorResponce(this.error) : errorMessage = HandlingErrorBaseResponce.hadelingError(error);
  
}
