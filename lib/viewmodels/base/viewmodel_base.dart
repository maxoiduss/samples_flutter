import '/viewmodels/viewmodels.dart';
import '/models/models.dart';

typedef ModelCache = ModelCacheContainer;
class EmptyModel extends Model {}
class EmptyViewModel extends ViewModelBase {
  @override void Function()? get initialization => null;
  @override Model Function() get modelBuilder => () => EmptyModel();
}

abstract class ViewModelBase<TModel extends Model, TArgs, TResult>
  extends Model
  with Cancelable, ManualDisposable, CacheStrategy<TModel>, HasKey, HasServices, HasWorkers
{ ViewModelBase() { _initModel(); }
  /// late init in _initialize
  late final TModel model;
  late final NavigationService navigation;
  late final StatisticWorker statisticSaver;
  /// abstract 
  void Function()? get initialization;
  TModel Function()? get modelBuilder;
  ///
  bool canModelBeCached = true;
  final List <Type> nestedViewModelTypes = [];

  bool _isBusy = false;
  bool get isBusy => _isBusy;
  set isBusy (bool val) { _isBusy = val; notifyListeners(); }

  Future performOnBusy(void Function() computation)
   => Future.microtask(() => isBusy = true)
            .then(defaultDelayOnBusy)
            .whenComplete(() => Future(computation))
            .whenComplete(() => isBusy = false);

  Future<void> initArgs(TArgs args) => performOnBusy(() async {
    try {
      this._args = args;
      await _initialize();
    } catch (e, s) { ExceptionsService.add(e, s); }
  });

  bool trySetResultNotNull(TResult? value) {
    try {
      _result = value ?? _result;
    } catch (e, s) { ExceptionsService.add(TypeError(), s); }
    return _result != null;
  }
  
  void checkState() {
    if (cancelableTasks.anyNotCompleted()) {
      setSoftlyBusy(true, andWaitTasks: true);
    } else {
      setSoftlyBusy(false);
    }
  }
  TArgs? _args;
  TArgs? get args => _args;
  TResult? _result;
  TResult? get result => _result;

  Future<void> _initialize() async {
    if (initialization case final init?) {
      await Future.sync(init).within(this);
    }
  }
  void _initModel({ModelCache? fromCache}) {
    final modelProxy = fromCache != null ? tryInitDataFromCache(fromCache)
    : (ModelCache.commonPreCache != null ?
        tryInitDataFromCache(ModelCache.commonPreCache!, preCache: true)
      : null) ?? tryInitData(modelBuilder);

    if (modelProxy case final TModel _model?) {
      model = _model..addListener(_onModelChanged);
    }
  }
  void _onModelChanged() => notifyListeners();

  final Tasks _cancelableTasks = [];
  
  @override bool get canDataBeCached => canModelBeCached;
  @override void resolveServices()
  {
    navigation = resolveService<NavigationService>();
    _initModel(fromCache: resolveService<ModelCacheContainer>());
  }
  @override void resolveWorkers() {
    statisticSaver = resolveWorker<StatisticWorker>();
  }
  @override get cancelableTasks => _cancelableTasks;
  @override void dispose() {
    canBeManuallyDisposed = true;
    _args = _result = null;
    _isBusy = false;

    model.removeListener(_onModelChanged);
    tryCacheOrDispose(model, model.dispose);
    cancelTasks();
    super.dispose();
  }
  @override int get hashCode => runtimeType.hashCode;
  @override bool operator ==(Object other) => other.runtimeType == runtimeType;
  @override String toString()
   => "$runtimeType ($key) - disposed: ${isDisposed} | multi: ${this is MultiUsable}";
}