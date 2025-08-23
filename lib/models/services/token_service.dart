import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models.dart';

class TokenService extends ServiceBase<TokenService> {
  final Set<int> _isolateTokenHashcodes = {};
  final Object _isolateToken = kIsWeb ?
    Object()
  : RootIsolateToken.instance!;

  RootIsolateToken? isolationTokenFor(Object obj)
   => kIsWeb || _isolateTokenHashcodes.contains(obj.hashCode) ?
    null : _isolateToken as RootIsolateToken;

  void isolationTokenUsedBy(Object obj)
   => _isolateTokenHashcodes.add(obj.hashCode);
}