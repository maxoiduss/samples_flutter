import 'package:flutter/material.dart';
import '/views/views.dart';
import '/models/models.dart';

typedef Widgeter = Widget Function();

class NavigationService extends ServiceBase<NavigationService> {
  static NavigationService? _this;
  static NavigationService get instance => _this ??= NavigationService._();
  
  NavigationService._() {
    _this = this;
  }
  final navigatorKey = GlobalKey<NavigatorState>();
  
  DependencyMVVMContainer? _container;
  DependencyMVVMContainer get container {
    if (_container == null) {
      throw InnerException("$DependencyMVVMContainer has not been initialized in ${this}");
    }
    return _container!;
  }
  set container (DependencyMVVMContainer mvvmContainer) => _container ??= mvvmContainer;
  get context => navigatorKey.currentContext!;

  BindingsBase? getDependencyViewFor<VM extends ViewModelBase>() => container.getViewFor<VM>();
  BindingsBase Function()? getDependencyViewBuilderFor<VM extends ViewModelBase>()
   => container.getViewBuilderFor<VM>();
  BindingsBase Function()? getDependencyViewBuilderForType(Type type)
   => container.getViewBuilderForType(type);
  Object? getDependencyDataFrom<VM extends ViewModelBase>() => container.getDataFrom<VM>();
  void setDependencyDataFor<VM extends ViewModelBase, TArgs>(TArgs? args)
   => container.setDataFor<VM>(args);
  void resetDependencyViewFor<VM extends ViewModelBase>() => container.resetViewFor<VM>();

  bool _noViewProvidedFor<TViewModel extends ViewModelBase>(Object? view) {
    _navigationErrorFor<VM>() => "Can't get view from $VM when navigate to it! ";

    if (view == null)
    {
      ExceptionsService.add(Exception(_navigationErrorFor<TViewModel>()),
        StackTrace.current);
      setDependencyDataFor<TViewModel, Null>(null);
      return true;
    }
    return false;
  }

  void _disposingOrNot<TViewModel extends ViewModelBase>(bool justDoIt) {
    if (justDoIt) { HasViewModels.disposeOccupied<TViewModel>(); }
  }

  Future goBack() async => Navigator.canPop(context) ? Navigator.pop(context) : {};

  Future open(Widget view, {bool popBefore = false}) {
    if (popBefore && Navigator.canPop(context)) { Navigator.pop(context); }

    return Navigator.push(context, MaterialPageRoute(builder: (c) => view));
  }

  Future openPage<TPage extends BindingsBase>(TPage pageProxy, {bool popBefore = false})
  {
    final page = pageAsWidget<TPage>(pageProxy, popBefore: popBefore);
    return Navigator.push(context, MaterialPageRoute(builder: (c) => page));
  }

  Widget pageAsWidget<TPage extends BindingsBase>(TPage pageProxy, {bool popBefore = false})
  {
    if (popBefore && Navigator.canPop(context)) { Navigator.pop(context); }

    var castErrorText = "The page $pageProxy isn't of type $ViewStateBase or $ViewStatelessBase. ";
    var page = (pageProxy is ViewStateBase ? pageProxy as ViewStateBase
    : pageProxy is ViewStatelessBase ? pageProxy as ViewStatelessBase
      : throw InnerException(castErrorText));

    return page.asWidget;
  }

  Future<Object?> openViewModel<TViewModel extends ViewModelBase, TArgs>(
    {TArgs? args, bool popBefore = false, bool disposeOccupiedViewModels = true}
  ) async
  {
    if (popBefore && Navigator.canPop(context)) { Navigator.pop(context); }

    final view = viewModelAsWidget<TViewModel, TArgs>(args: args, popBefore: popBefore);
    if (_noViewProvidedFor<TViewModel>(view)) { return null; }

    await Navigator.push(context, MaterialPageRoute(builder: (c) => view!));
    _disposingOrNot<TViewModel>(disposeOccupiedViewModels);

    final result = getDependencyDataFrom<TViewModel>();
    setDependencyDataFor<TViewModel, TArgs>(args);

    return result is Future ? result : Future.value(result);
  }

  Widget? viewModelAsWidget<TViewModel extends ViewModelBase, TArgs>(
    {TArgs? args, bool popBefore = false, bool disposeOccupiedViewModels = true} )
  {
    _disposingOrNot<TViewModel>(disposeOccupiedViewModels);

    setDependencyDataFor<TViewModel, TArgs>(args);
    final base = getDependencyViewFor<TViewModel>();
    
    return base?.asWidget;
  }

  Future<Object?> switchToViewModel<TViewModel extends ViewModelBase, TParentViewModel extends ViewModelBase, TArgs>(
    TParentViewModel onViewModel, {TArgs? args, bool popBefore = false} ) async
  {
    if (popBefore && Navigator.canPop(context)) { Navigator.pop(context); }

    setDependencyDataFor<TViewModel, TArgs>(args);

    final Widgeter? childBuilder = getDependencyViewBuilderFor<TViewModel>() as Widgeter;
    if (_noViewProvidedFor<TViewModel>(childBuilder)) { return null; }

    final HasSubViews parentRoot = getDependencyViewFor<TParentViewModel>() as HasSubViews;
    if (_noViewProvidedFor<TViewModel>(parentRoot)) { return null; }
    
    parentRoot.subs.reinsert(Nesting(TViewModel, childBuilder!));
    onViewModel.notifyListeners();

    var result = getDependencyDataFrom<TViewModel>();
    return result is Future ? result : Future.value(result);
  }
  
  void initViewNestingsOn<TViewModel extends ViewModelBase>(TViewModel onViewModel, HasSubViews itsView) {
    if (onViewModel.nestedViewModelTypes.isEmpty) { return; }
    if (itsView.subs.isEmpty) {
      final List<Nesting> views = onViewModel.nestedViewModelTypes
        .where((type) => getDependencyViewBuilderForType(type) != null)
        .map((type) => Nesting(type, getDependencyViewBuilderForType(type)! as Widgeter))
        .toList();
      itsView.subs.addAll(views);
    }
  }
}