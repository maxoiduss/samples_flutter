import 'package:flutter/material.dart';

interface class Dependency<Type1, Type2> {
  Dependency(this._getType1, this._getType2, {this.isPermanent = false}) {
    if (isPermanent) {
      _instance2 = _getType2.call();
      _getType2 = () => _instance2!;
    }
  }
  Dependency.copy(Dependency<Type1, Type2> source)
  : _getType1 = source._getType1,
    _getType2 = source._getType2,
    _instance2 = source._instance2,
    _data = source._data,
    isPermanent = source.isPermanent;

  final bool isPermanent;
  final Type1 Function() _getType1;
  Type2 Function() _getType2;
  Type1? _instance1;
  Type2? _instance2;
  
  BuildContext? context;
  BuildContext? getContext() => context;

  Object? _data;
  getData() => _data;
  setData(data) => _data = data;

  Type2 getType2() => _getType2.call();
  Type1 getType1() => _instance1 ??= _getType1.call();
  Type1 Function() getType1Builder() => _getType1;
  Type getType1Type() => Type1.runtimeType;
}