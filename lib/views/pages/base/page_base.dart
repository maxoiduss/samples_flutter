import 'package:flutter/material.dart';
import '/views/base/view_base.dart';
import '/viewmodels/base/viewmodel_base.dart';

abstract class PageBase extends ViewBase<PageStateBase> {
  const PageBase({super.key, super.placeholder, this.title});
  
  final String? title;
  
  @override Widget get asWidget => this;
}

abstract class PageStateBase<TViewModel extends ViewModelBase>
  extends ViewStateBase<PageBase, TViewModel>
{
  TViewModel get vm => viewModel;
}

abstract class PageStatelessBase<TViewModel extends ViewModelBase>
  extends ViewStatelessBase<TViewModel>
{
  PageStatelessBase({super.key, super.placeholder, this.title});
  
  final String? title;

  TViewModel get vm => viewModel;
}
