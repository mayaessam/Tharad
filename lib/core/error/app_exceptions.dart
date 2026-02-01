class AppException implements Exception {
  final String message;
  AppException(this.message);
}

class NetworkException extends AppException {
  NetworkException(super.message);
}

class UnauthorizedException extends AppException {
  UnauthorizedException() : super('غير مصرح، برجاء تسجيل الدخول');
}

class ValidationException extends AppException {
  ValidationException(super.message);
}
