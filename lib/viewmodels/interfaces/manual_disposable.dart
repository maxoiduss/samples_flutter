abstract mixin class ManualDisposable {
  static final Map<Type, void Function()> _manualDisposeActions = {};

  bool? canBeManuallyDisposed = false;
  
  final Map<Type, void Function()> disposeActions = _manualDisposeActions;
}