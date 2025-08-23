import 'dart:async';
import 'dart:convert';
import 'dart:developer' as dev;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/views/views.dart' show App;
import '/models/models.dart';

typedef StatisticType = (Statistic, Type);

@immutable class StatisticWorker extends Worker<StatisticType> {
  const StatisticWorker({required super.callPeriodInSeconds, required this.allViewModelsType});

  final Iterable<Type> Function() allViewModelsType;

  (String, String, String) pattern(obj) => ("${obj}-tap", "${obj}-last", "${obj}-all");

  @override IsolateMethod get isolation => super.isolation;
  @override TokenService? get tokens => App.tokens;
  @override StatisticType Function()? get currentData => 
    () => StatisticAggregator().currentStatisticType;

  @override Future workingWith(StatisticType? data, {int? iteration}) {
    final (Statistic viewStat, Type viewType) = data ?? (Statistic(), Object);

    if (viewType == Object) {
      return Future.value();
    }
    final names = pattern(viewType);
    
    dev.log("""[on-worker][${iteration ?? ''}]
      ${names.$1}: ${viewStat.tapsCount}, 
      ${names.$2}: ${viewStat.lastSessionsDuration.inSeconds}, 
      ${names.$3}: ${viewStat.allSessionsDuration.inSeconds}""");

    return SharedPreferences.getInstance().then((prefs) => Future.wait([
      prefs.setInt(names.$1, viewStat.tapsCount),
      prefs.setInt(names.$2, viewStat.lastSessionsDuration.inSeconds),
      prefs.setInt(names.$3, viewStat.allSessionsDuration.inSeconds)
    ]));
  }

  Future sendReaden() async {
    final stats = await SharedPreferences.getInstance().then((prefs) {
      return allViewModelsType.call().map((type) {
        final names = pattern(type);
        return {
          'view' : type.toString(),
          'taps' : prefs.getInt(names.$1) ?? 0,
          'last' : prefs.getInt(names.$2) ?? 0,
          'alls' : prefs.getInt(names.$3) ?? 0
        };
      });
    }).then((maps) => jsonEncode(maps.toList()));
    
    dev.log("[on-worker][json]: $stats");
  }
}