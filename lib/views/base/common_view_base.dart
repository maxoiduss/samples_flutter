import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:developer' as dev;
import '../views.dart';

mixin CommonViewBase<TViewModel extends ViewModelBase>
  on HasViewModels, HasContent, HasSubViews
{
  static late TViewModel? Function<TViewModel extends ViewModelBase>() getFromContainer;
  static Widget get progressView => CircularProgressIndicator();

  abstract final Widget? placeholder;

  TViewModel createViewModel() => getFromContainer<TViewModel>()
                                 .onManualDispose(CommonViewBase.disposeViewModel)
                                 .initData();

  TViewModel get viewModel => resolveViewModel(viewModelBuilder: createViewModel);
  
  Widget get asWidget => (this as BindingsBase).asWidget;
 
  static void disposeViewModel<TViewModel extends ViewModelBase>(TViewModel viewModel) {
    if (!viewModel.isDisposed) {
      viewModel.dispose();
    }
    stopDisposing<TViewModel>(viewModel);
    resetViewFor<TViewModel>(viewModel);
  }

  static void stopDisposing<TViewModel extends ViewModelBase>(TViewModel viewModel)
   => viewModel.onManualDispose((_) {}, isStillRequired: false);

  static void resetViewFor<TViewModel extends ViewModelBase>(TViewModel viewModel)
  {
    final data = MultiUsable.tryKeepDataFrom(viewModel);
    viewModel.navigation.resetDependencyViewFor<TViewModel>();
    viewModel.navigation.setDependencyDataFor<TViewModel, Object?>(data);
  }

  void waitToBeBuildThen(void Function() callback)
   => WidgetsBinding.instance.addPostFrameCallback((duration) => callback());
  
  Widget buildProvider(BuildContext context) => ChangeNotifierProvider<TViewModel>(
    lazy: true,
    create: (c) => viewModel..initNestings(this),
    key: viewModel.key,
    builder: (vmContext, vmWidget) {
      dev.log('build on $runtimeType was called');
      return Consumer<TViewModel>(builder: _buildContent);
    }
  );
  
  Widget _buildContent(BuildContext context, TViewModel viewModel, Widget? child)
  { ///remove progressView in the future
    final Widget? placeholder = this.placeholder ?? progressView;
    List<Widget> contents = placeholder == null ?
      [content!()]
    : [content!(), Visibility(
          visible: viewModel.isBusy,
          child: Center(
            child: Center(child: placeholder),
          ),
        )
      ];
    return Stack(alignment: AlignmentDirectional.center,
      children: contents
    );
  }
}