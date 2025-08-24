import 'package:flutter/material.dart';
import '/models/models.dart';
import '/views/views.dart';

@immutable class DependencyMVVMContainer extends DependencyContainerBase {
  const DependencyMVVMContainer();

  static Iterable<Type> getAllViewModelTypes() => DependencyContainerBase._container.keys;

  void registerViewAndViewModel<TView extends BindingsBase, TViewModel extends ViewModelBase>
  (TView Function() getViewFunction, TViewModel Function() viewModelBuilder,
    {bool isPermanentViewModel = false, bool mustBeUpdated = false})
   => DependencyContainerBase.registerDependencyPair(
      getViewFunction,
      viewModelBuilder,
      isPermanentViewModel,
      mustBeUpdated);

  TViewModel? getViewModel<TViewModel extends ViewModelBase>()
   => DependencyContainerBase.getType2Instance<TViewModel>();

  BindingsBase? getViewFor<TViewModel extends ViewModelBase>()
   => DependencyContainerBase.getType1For<TViewModel, BindingsBase>();

  BindingsBase Function()? getViewBuilderFor<TViewModel extends ViewModelBase>()
   => DependencyContainerBase.getType1BuilderFor<TViewModel, BindingsBase>();
  BindingsBase Function()? getViewBuilderForType(Type type)
   => DependencyContainerBase.getType1BuilderForType<BindingsBase>(type);

  void resetViewFor<TViewModel extends ViewModelBase>()
   => DependencyContainerBase.resetTypeFor<TViewModel>();

  Object? getDataFrom<T>() => DependencyContainerBase.getDataFor<T>();
  void setDataFor<T>(data) => DependencyContainerBase.setDataFor<T>(data);

  BuildContext? getViewContextOf<TViewModel extends ViewModelBase>()
   => DependencyContainerBase._container[TViewModel]?.getContext();
  void saveViewContextFor<TViewModel extends ViewModelBase>(BuildContext context)
   => DependencyContainerBase._container[TViewModel]!.context = context;
}

abstract interface class DependencyContainerBase {
  const DependencyContainerBase();

  @protected
  static final Map<Type, Dependency> _container = {};

  @protected
  static void registerDependencyPair<Type1, Type2>
  (Type1 Function() getType1Function, Type2 Function() type2Builder,
    [bool isPermanentType2 = false, bool mustBeUpdated = false])
  {
    if (!_container.containsKey(Type2) || mustBeUpdated) {
      _container[Type2] = Dependency(getType1Function, type2Builder, isPermanent: isPermanentType2);
    }
  }
  @protected
  static bool isPermanent<Type2>() {
    if (_container.containsNonNullKey(Type2)) {
      return _container[Type2]!.isPermanent;
    }
    return false;
  }
  @protected
  static TypeN? getType1For<Type2, TypeN>() {
    if (_container.containsNonNullKey(Type2)) {
      return _container[Type2]!.getType1();
    }
    return null;
  }
  @protected
  static TypeN Function()? getType1BuilderFor<Type2, TypeN>() {
    if (_container.containsNonNullKey(Type2)) {
      return _container[Type2]!.getType1Builder() as TypeN Function();
    }
    return null;
  }
  @protected
  static TypeN Function()? getType1BuilderForType<TypeN>(Type type) {
    if (_container.containsNonNullKey(type)) {
      return _container[type]!.getType1Builder() as TypeN Function();
    }
    return null;
  }
  @protected
  static void resetTypeFor<Type2>() {
    if (_container.containsKey(Type2)) {
      final dependency = _container[Type2]!;
      _container[Type2] = Dependency.copy(dependency);
    }
  }
  @protected
  static Type2? getType2Instance<Type2>() {
    if (_container.containsNonNullKey(Type2)) {
      return _container[Type2]!.getType2() as Type2;
    }
    return null;
  }
  @protected
  static Object? getDataFor<Type2>() {
    if (_container.containsNonNullKey(Type2)) {
      return _container[Type2]!.getData();
    }
    return null;
  }
  @protected
  static void setDataFor<Type2>(data) {
    if (_container.containsNonNullKey(Type2)) {
      _container[Type2]!.setData(data);
    }
  }
}