import 'package:flutter/material.dart';

abstract class Model extends ChangeNotifier {
  List<VoidCallback> listeners = [];
  bool isDisposed = false;

  /// Call to notify changes.
  /// Common pattern for setter: '(m, v) => m.value != v ? (m.value = v) == v : false' where m is [ChangeNotifier] object.
  static set<TModel extends Model, TArg>(TModel model, TArg val, bool Function(TModel model, TArg val) setter) {
    if (setter(model, val)) {
      model.notifyListeners();
    }
  }

  @override void addListener(VoidCallback listener) {
    listeners.add(listener);
    super.addListener(listener);
  }
  @override void removeListener(VoidCallback listener) {
    listeners.remove(listener);
    super.removeListener(listener);
  }
  @override void notifyListeners() => isDisposed ? {} : super.notifyListeners();

  @override void dispose() {
    if (isDisposed) {
      return;
    }
    isDisposed = true;
    super.notifyListeners();

    for (var listener in listeners) {
      super.removeListener(listener);
    }
    listeners.clear();
    super.dispose();
  }
}