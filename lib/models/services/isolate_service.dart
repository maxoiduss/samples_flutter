import 'dart:async';
import 'dart:isolate';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import '/models/models.dart';

enum IsolateMethod {
  run, spawn
}

interface class Spawnable<R> extends IsolateService {
  const Spawnable(this.loop, this.handle, this.port, {this.tokens});

  final SendPort port;
  final FutureOr Function(void Function(dynamic)) loop;
  final FutureOr Function(R?, {int? iteration}) handle;
  final TokenService? tokens;
}

abstract class IsolateService {
  const IsolateService();
  
  static Future run<R>(
    FutureOr<R> Function() computation,
    {TokenService? useTokens}
  )
   => kIsWeb ?
    Future(() {
      Future(computation);
      return true;
    })
  : Isolate.run(() {
    var token = useTokens?.isolationTokenFor(computation);
    if (token != null) {
      BackgroundIsolateBinaryMessenger.ensureInitialized(token);
      useTokens?.isolationTokenUsedBy(computation);
    }
    return computation();
  });

  static Future spawn<R>(
    FutureOr Function(void Function(dynamic)) repeatRule,
    FutureOr Function(R?, {int? iteration}) handleData,
    R Function()? dataGetter,
    {TokenService? useTokens}
  )
   => kIsWeb ?
    Future(() {
      repeatRule((i) async =>
        await handleData(dataGetter?.call(), iteration: i));
      return true;
    })
  : Future.sync(() async
  {
    void _entryPoint(Spawnable<R> spawned)
    {
      void requesting(dynamic newInt) => spawned.port.send(newInt);

      var token = spawned.tokens?.isolationTokenFor(spawned.port);
      if (token != null) {
        BackgroundIsolateBinaryMessenger.ensureInitialized(token);
        spawned.tokens?.isolationTokenUsedBy(spawned.port);
      }
      final handshake = ReceivePort();
      spawned.port.send(handshake.sendPort);

      int checker = 0;
      handshake.listen((dynamic data) {
        if (checker.checkIsNewInt(data))
        { checker = data; }

        if (data is R?)
        { spawned.handle(data, iteration: checker); }
      });

      Future.sync(() => spawned.loop(requesting));
    }

    final receivePort = ReceivePort();
    await Isolate.spawn<Spawnable<R>>(
      _entryPoint,
      new Spawnable<R>(repeatRule, handleData, tokens: useTokens,
                       receivePort.sendPort)
    );

    final broadcastPort = receivePort.asBroadcastStream();
    final communicationPort = await broadcastPort.first as SendPort;
    int checker = 0;
    
    broadcastPort.listen((data) { 
      if (checker.checkIsNewInt(data)) {
        checker = data;
        communicationPort.send(checker);
        communicationPort.send(dataGetter?.call());
      }}, onDone: () {
        receivePort.close();
      },  onError: (_) =>
        receivePort.close()
    );
    return receivePort;
  });
}