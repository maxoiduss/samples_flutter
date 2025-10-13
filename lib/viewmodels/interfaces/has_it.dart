import 'package:flutter/material.dart';
import '/views/views.dart';
import '/models/models.dart';

typedef CM = HasContextManager;

interface class HasContextManager {
  static late BuildContext _lastProvidedContext;

  void changeContextTo(BuildContext value) => _lastProvidedContext = value;
}

abstract mixin class HasServices {
  static BuildContext get _lastProvidedContext => CM._lastProvidedContext;

  void resolveServices();

  TService resolveService<TService extends ServiceBase<TService>>() {
    return ServiceProvider.of<TService>(_lastProvidedContext);
  }
}

abstract mixin class HasWorkers {
  static BuildContext get _lastProvidedContext => CM._lastProvidedContext;

  void resolveWorkers();

  TWorker resolveWorker<TWorker extends WorkerBase>() {
    return WorkerProvider.of<TWorker>(_lastProvidedContext);
  }
}

abstract mixin class HasViewModels {
  static BuildContext get _lastProvidedContext => CM._lastProvidedContext;

  static void disposeOccupied<TViewModel extends ViewModelBase>() {
    ViewModelProvider.rm<TViewModel>(_lastProvidedContext);
  }

  TViewModel resolveViewModel<TViewModel extends ViewModelBase>({TViewModel Function()? viewModelBuilder}) {
    return ViewModelProvider.of<TViewModel>(_lastProvidedContext, viewModelToInit: viewModelBuilder);
  }
}

abstract mixin class HasSubViews {
  static BuildContext get _lastProvidedContext => CM._lastProvidedContext;

  SubViews get subs;

  SubViews resolveNestedViews(Type viewMaintainerType, {SubViews Function()? viewsToInit}) {
    return SubViewsProvider.of(viewMaintainerType, _lastProvidedContext, nestingsToInit: viewsToInit);
  }
}

abstract mixin class HasContent {
  Widget Function()? get content;
}

abstract mixin class HasKey {
  UniqueKey key = UniqueKey();
}