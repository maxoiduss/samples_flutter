import '/models/models.dart';

class StatisticAggregator extends ServiceBase<StatisticAggregator> {
  static final List<Future> futures = [];
  static final Map<Type, Statistic> _stats = {};
  static Type _currentSessionType = Object;

  (Statistic, Type) get currentStatisticType {
    if (_stats.containsKey(_currentSessionType)) {
      final stat =_stats[_currentSessionType]?.clone() ?? Statistic();
      return (stat, _currentSessionType);
    } else {
      return (Statistic(), Object);
    }
  }
  /// Make some action scheduled by dart event loop.
  /// That avoids multicalls from different callers to static fields.
  void perform(void Function() action) {
    Future.microtask(action);
  }

  void _tryChangeOrInitStatisticFor<T>() {
    if (!_stats.containsKey(T)) {
      _stats[T] = Statistic();
    }
    _currentSessionType = T;
  }
  void addTapsFor<T>({int count = 1}) => perform(() {
    _tryChangeOrInitStatisticFor<T>();
    _stats[T]!.tapsCount += count;
  });
  void addDurationFor<T>(Duration duration) => perform(() {
    if (_stats.containsNonNullKey(T)) {
      _stats[T]!.lastSessionsDuration = duration;
      _stats[T]!.allSessionsDuration += duration;
    }
  });
  void startSessionFor<T>() => perform(() {
    if (_currentSessionType == T) {
      return;
    }
    if (_stats.containsNonNullKey(_currentSessionType)) {
      var duration = DateTime
        .now()
        .difference(_stats[_currentSessionType]!.lastSessionsStartTime);
      _stats[_currentSessionType]!.lastSessionsDuration = duration;
      _stats[_currentSessionType]!.allSessionsDuration += duration;
    }
    _tryChangeOrInitStatisticFor<T>();
    _stats[_currentSessionType]!.lastSessionsStartTime = DateTime.now();
  });
}