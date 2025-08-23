import 'package:flutter/material.dart';
import '/models/models.dart' as Models;
import '/views/views.dart';

class BadViewStateBase extends ViewStateBase {
  /// Maybe you mess up with state naming?
  @override Widget Function()? content;
}

abstract class ViewBase<TState extends State<StatefulWidget>>
  extends StatefulWidget
  with HasSubViews
  implements BindingsBase
{
  final Widget? placeholder;
  BindingsBase createBindableViewState();

  const ViewBase({super.key, this.placeholder});

  TState _createViewState() {
    final state = createBindableViewState();
    return state is TState ? state as TState : BadViewStateBase() as TState;
  }
  // ignore: no_logic_in_create_state
  @override State<StatefulWidget> createState() => _createViewState();
  @override SubViews get subs
   => resolveNestedViews(runtimeType, viewsToInit: () => SubViews(tkey: runtimeType));
}

abstract class ViewStateBase<
    TView extends ViewBase<State<StatefulWidget>>,
    TViewModel extends ViewModelBase>
  extends State<TView>
  with HasViewModels, HasContent, HasSubViews,
       CommonViewBase<TViewModel>
  implements BindingsBase
{
  @override late final Widget? placeholder = widget.placeholder;
  @override SubViews get subs => widget.subs;
  @override Widget get asWidget => widget;

  @override void initState() {
    viewModel.onManualDispose(CommonViewBase.disposeViewModel, isStillRequired: false);
    viewModel.checkState();
    super.initState();
  }
  @override void dispose() {
    final viewModel = resolveViewModel<TViewModel>();
    CommonViewBase.stopDisposing(viewModel);
    CommonViewBase.resetViewFor(viewModel);
    super.dispose();
  }
  @override Widget build(BuildContext context)
   => startViewSession(buildProvider(context));

  Future waitToBeMountedThen(void Function() callback)
   => Future.doWhile(() => !mounted).whenComplete(callback);
}

abstract class ViewStatelessBase<TViewModel extends ViewModelBase>
  extends StatelessWidget
  with HasViewModels, HasContent, HasSubViews,
       CommonViewBase<TViewModel>
  implements BindingsBase
{
  static Models.DependencyMVVMContainer get appMVVMContainer => App.mvvmContainer;
  const ViewStatelessBase({super.key, this.placeholder});

  @override final Widget? placeholder;
  @override Widget get asWidget => this;
  @override SubViews get subs
   => resolveNestedViews(runtimeType, viewsToInit: () => SubViews(tkey: runtimeType));
  @override Widget build(BuildContext context) {
    appMVVMContainer.saveViewContextFor<TViewModel>(context);
    return startViewSession(buildProvider(context));
  }
  BuildContext? get context => appMVVMContainer.getViewContextOf<TViewModel>();
}