import '/models/models.dart';

class ModelCacheContainer
  extends CacheContainer<Model>
  with ServiceBase<ModelCacheContainer>
{
  static ModelCacheContainer? commonPreCache;

  ModelCacheContainer({List<dynamic>? preCache})
  {
    if (preCache != null && preCache.isNotEmpty) {
      preCache.forEach((item) =>
        switch (item) {
          (Type asType, Model model) => addObjectAs(model, asType),
                        Model model  => addObjectAs(model, model.runtimeType),
          _ => ()
        }
      );
      commonPreCache = this;
    }
  }
  static Map<Type, Model> _models = {};

  void _updateModels() => _models = _cache;

  @override void addObjectAs<TModel extends Model>(TModel model, Type asType) {
    super.addObjectAs(model, asType); _updateModels();
  }
  @override void addObject<TModel extends Model>(TModel model) {
    super.addObject(model); _updateModels();
  }
  @override void updateObject<TModel extends Model>(TModel model) {
    super.updateObject(model); _updateModels();
  }
  @override void removeObject<TModel extends Model>() {
    super.removeObject<TModel>(); _updateModels();
  }
  @override void removeExactObject<TModel extends Model>(TModel model) {
    super.removeExactObject(model); _updateModels();
  }
  @override TModel? getObject<TModel extends Model>()
    => _models.containsKey(TModel) ? _models[TModel] as TModel : null;
}

abstract class CacheContainer<T> {
  final Map<Type, T> _cache = {};

  void addObjectAs<TObj extends T>(TObj object, Type asType) => _cache[asType] = object;
  void addObject<TObj extends T>(TObj object) => _cache[TObj] = object;
  void updateObject<TObj extends T>(TObj object) => _cache.containsKey(TObj) ? _cache[TObj] = object : {};
  void removeObject<TObj extends T>() => _cache.remove(TObj);
  void removeExactObject<TObj extends T>(TObj object) => _cache.removeWhere((key, value) => value == object);
  TObj? getObject<TObj extends T>() => _cache.containsKey(TObj) ? _cache[TObj] as TObj : null;
}