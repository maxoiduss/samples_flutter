import 'package:samples_flutter/models/models.dart';

class InnerException implements Exception {
  InnerException(this.message) {
    ExceptionsService.add(Exception(message), StackTrace.current);
  }

  final Object message;
}