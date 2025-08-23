import 'package:flutter/material.dart';
import '/models/models.dart';

class Command<TArg> extends ChangeNotifier {
  Command(this.action);

  final Future Function(TArg?) action;

  bool _running = false;
  bool get running => _running;

  Exception? _error;
  Exception? get error => _error;

  bool _completed = false;
  bool get completed => _completed;

  /// Execute the Command with potential argument
  void go([TArg? arg]) async => await _execute(arg);

  Future<void> _execute(TArg? arg) async {
    if (_running) { return; }

    _running = true;
    _completed = false;
    _error = null;

    try
    {
      await action(arg);
      _completed = true;
    } on Exception catch (error) {
      _error = error;
      ExceptionsService.add(error);
    } finally {
      _running = false;
      notifyListeners();
    }
  }

  void clear() {
    _running = false;
    _error = null;
    _completed = false;
    notifyListeners();
  }
}