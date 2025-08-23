abstract mixin class DataProviderBase<TData> {
  abstract bool isReady;
  TData provide();
}