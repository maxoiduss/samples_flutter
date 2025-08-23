import '/models/models.dart';
import 'dart:developer' as dev;

class ExceptionsService extends ServiceBase<ExceptionsService> {
  static final Map<DateTime, Exceptions> _exceptionList = {};
  static Map<DateTime, Exceptions> get exceptionList => _exceptionList;

  static final List<Function> _callbacks = [];
  static List<Function> get callbacks => _callbacks;

  static void add(Object ex, [StackTrace? trace, bool withCallback = false]) {
    var time = DateTime.now();
    if (ex is Exception) {
      _exceptionList[time] = Exceptions(time, ex, null, trace);
    } else if (ex is Error) {
      _exceptionList[time] = Exceptions(time, Exception(ex.toString()), ex, ex.stackTrace ?? StackTrace.current);
    }
    if (withCallback) {
      for (var f in callbacks) {
        f.call();
      }
    }
    dev.log(_exceptionList[time].toString());
  }

  static void clear() {
    _exceptionList.clear();
    _callbacks.clear();
  }
}

class Exceptions {
  const Exceptions(this.time, this.exception, this.error, this.trace);

  final DateTime time;
  final Exception exception;
  final Error? error;
  final StackTrace? trace;

  @override bool operator == (Object other) =>
    time == (other is Exceptions ? (other).time : DateTime.now());
  @override int get hashCode => time.hashCode;
  @override String toString() => '''<<Exception caught>> Time: $time>> 
            Exception: $exception>> Error: $error>> StackTrace: $trace''';
}