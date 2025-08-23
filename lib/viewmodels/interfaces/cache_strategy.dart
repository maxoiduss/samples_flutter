import '../../models/models.dart';

/// One time initiation strategy.
mixin CacheStrategy<T> {
  bool get canDataBeCached;

  CacheContainer? _dataCacheContainer;
  T Function()? _dataBuilder;
  void Function()? _dataDisposer;

  T? tryInitData(T Function()? builder) {
    _dataBuilder ??= builder;
    
    if (!canDataBeCached) {
      return _dataBuilder?.call();
    }
    return null;
  }
  
  T? tryInitDataFromCache(CacheContainer container, {preCache = false}) {
    if (_dataCacheContainer != null)
    { return null;} /// data has been inited

    _dataCacheContainer = container;

    if (canDataBeCached) {
      final data = _dataCacheContainer?.getObject<T>();

      if (preCache && data == null) {
        _dataCacheContainer = null;
      }
      return data ?? _dataBuilder?.call();
    }
    return null;
  }

  void tryCacheOrDispose(T data, [void Function()? disposer]) {
    _dataDisposer ??= disposer;

    if (canDataBeCached) {
      _dataCacheContainer?.addObject(data);
    } else {
      _dataDisposer?.call();
    }
  }
}