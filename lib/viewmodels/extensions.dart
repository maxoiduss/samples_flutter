import 'package:flutter/foundation.dart';
import '/views/views.dart';
import '/models/extensions.dart' show TasksExtension;
import '/models/models.dart' show InnerException;

extension ViewModelExtensions<TViewModel extends ViewModelBase> on TViewModel?
{
  ViewModelBase get _this => this! as ViewModelBase;

  @protected void saveResult<T>(T? value)
  {
    if (this == null) { return; }
    if (_this.trySetResultNotNull(value)) {
      _this.navigation.setDependencyDataFor<TViewModel, T>(_this.result);
    }
  }

  TViewModel initData() {
    if (this == null) { throw InnerException("The $TViewModel is null on 'initData()'"); }
    
    _this.resolveWorkers();
    _this.resolveServices();
    
    final args = _this.navigation.getDependencyDataFrom<TViewModel>();
    Future.sync(() => _this.initArgs(args));

    return this!;
  }

  void initNestings(CommonViewBase inView) {
    _this.navigation.initViewNestingsOn<TViewModel>(this!, inView as HasSubViews);
  }

  void setSoftlyBusy(bool value, {bool andWaitTasks = false}) {
    if (_this.isBusy != value) {
      _this.isBusy = value;
    }
    if (andWaitTasks) {
      Future(() async => _this.isBusy = await _this.cancelableTasks.wait());
    }
  }
  
  Future<void> defaultDelayOnBusy(bool p) => Future.delayed(Duration(milliseconds: 0));
}

extension ManualDisposableExtension<TViewModel extends ManualDisposable> on TViewModel?
{
  ViewModelBase get _this => this! as ViewModelBase;
  Map<Type, void Function()> get disposeActions => _this.disposeActions;

  TViewModel? onManualDispose(final void Function(TViewModel) action, {bool isStillRequired = true})
  {
    @protected manualDispose() {
      if (this != null && this?.canBeManuallyDisposed == true) {
        action(this!);
      }
    }
    @protected tryAddDisposeActionAsListener() {
      if (_this.listeners.contains(disposeActions[TViewModel]) == false) {
        _this.addListener(disposeActions[TViewModel] ?? (){});
      }
    }
    @protected tryRemoveDisposeActionFromListeners() {
      if (disposeActions.containsKey(TViewModel)) {
        _this.removeListener(disposeActions[TViewModel] ?? (){});
        disposeActions.remove(TViewModel);
      }
    }

    if (this == null) { return this; }

    if (isStillRequired)
    {
      disposeActions[TViewModel] = manualDispose;
      tryAddDisposeActionAsListener();
    }
    else
    {
      tryRemoveDisposeActionFromListeners();
      _this.canBeManuallyDisposed = null;
    }
    return this;
  }
}