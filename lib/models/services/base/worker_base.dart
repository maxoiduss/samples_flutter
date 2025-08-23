import 'dart:async';
import 'dart:isolate' show ReceivePort;
import 'package:flutter/foundation.dart';
import '/models/models.dart';

interface class WorkerState {
  bool isOff = true;
  Object? process;
}

abstract class WorkerBase {
  const WorkerBase({required this.callPeriodInSeconds});

  final int maxMinutesToAutoRun = 30;
  final int callPeriodInSeconds;
  
  static final Map<Type, WorkerState> _running = {};

  WorkerState _tryInitOrGetState() {
    if (!_running.containsNonNullKey(this.runtimeType)) {
      _running[this.runtimeType] = WorkerState();
    }
    return _running[this.runtimeType]!;
  }

  @protected bool get running => _tryInitOrGetState().isOff == false;
  @protected set running (bool value) => _tryInitOrGetState().isOff = !value;
  @protected Object? get process => _tryInitOrGetState().process;
  @protected set process (Object? value) => _tryInitOrGetState().process = value;

  @protected TokenService? get tokens;
  
  @protected IsolateMethod get isolation;
}

abstract class Worker<T> extends WorkerBase {
  const Worker({required super.callPeriodInSeconds, this.dataProvider});

  T Function()? get currentData;
  Future workingWith(T? data, {int? iteration});

  final DataProviderBase<T>? dataProvider;

  @override IsolateMethod get isolation
   => currentData == null && dataProvider == null ?
    IsolateMethod.run // we don't need to contact with main isolate
  : IsolateMethod.spawn;
  
  Future _repeatJob(void Function(dynamic) job) async {
    final period = Duration(seconds: callPeriodInSeconds);
    await for (final counter in Stream<int>.periodic(period, (v) => v))
    {
      job(counter);

      if (process == true
        && !running)
      { break; }

      if (isolation == IsolateMethod.run
        && (counter * callPeriodInSeconds) / 60 > maxMinutesToAutoRun)
      { break; }
    }
  }

  Future run() async {
    if (running) {
      return;
    }
    running = true;

    if (dataProvider != null) {
      await Future.doWhile(() => dataProvider?.isReady == false);
    }
    final tryData = dataProvider != null ?
      () => dataProvider!.provide()
    : currentData;

    process = await switch (isolation)
    {
      IsolateMethod.run => IsolateService.run(() =>
        _repeatJob((i) async =>
          await workingWith(tryData?.call(), iteration: i)
      ), useTokens: tokens),
      IsolateMethod.spawn => IsolateService.spawn<T>(
        _repeatJob, workingWith, tryData, useTokens: tokens
      )
    };
  }

  void stop() {
    if (!running) {
      return;
    }
    running = false;

    if (process is ReceivePort) {
      final port = process as ReceivePort;
      port.close();
    }
  }
}