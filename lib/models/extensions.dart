import 'package:meta/meta.dart';
import 'dart:async';
import 'dart:developer' as dev;
import '/models/models.dart';
import '../views/views.dart';

typedef Task = WeakReference<Future>;

extension IntExtension on int {
  bool checkIsNewInt(dynamic data)
    => data is int && data != this;
}
extension ModelExtension on Object {
  @doNotSubmit
  /// Helps developers watch all controlled exceptions in a debug.
  /// Must be removed on Release.
  get exceptions => ExceptionsService.exceptionList;
}
extension StringExtension on String {
  BindingsBase? get l => null;
}
extension ListExtension<T> on List<T> {
  ObservableList<T> toObservable() => ObservableList.fromList(this);
}
extension SetExtension<T> on Set<T> {
  void replaceAll(Set<T> sequence) {
    this.removeAll(sequence);
    this.addAll(sequence);
  }
}
extension MapExtension<K, V> on Map<K, V> {
  bool containsNonNullKey(K key) {
    return this.containsKey(key) && this[key] != null;
  }
}
extension TasksExtension on List<Task> {
  bool anyNotCompleted({String? debugInfo})
   => any((task) => !task.target.isCompleted(info: debugInfo));

  Future<bool> wait() async {
    await Future.wait(this.map((r) => r.target ?? Future.value()));
    return false;
  }
}
extension FutureGenericExtension<T> on Future<T>?
{ /// Checks if the future has returned a value; using a Completer.
  bool isCompleted({String? info}) {
    if (info case final _info?) {
      dev.log("Future is ${this} - $_info");
      this?.whenComplete(() => dev.log("Future ${this} is completed"));
    }
    if (this == null) { return true; }

    final completer = Completer<T>();
    this!.then(completer.complete)
         .catchError(completer.completeError);
    return completer.isCompleted;
  }
}
extension FutureDynamicExtension on Future {
  /// Used to sync Future with cancelable object to collect tasks (futures).
  /// Essential use-case is to call within() after sync().
  Future within(Cancelable taskContainer) {
    taskContainer.cancelableTasks.add(WeakReference(this));
    return switch (taskContainer.cancelableTasks.last.target) {
      final task? => task,
      null => Future.value()
    };
  }
}