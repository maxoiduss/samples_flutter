import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/views/views.dart';
import '../../models/models.dart';

class ViewModelProvider extends Provider<ViewModelCollector>
{
  static ViewModelCollector getCollectionBy(BuildContext context)
   => Provider.of<ViewModelCollector>(context, listen: false);

  ViewModelProvider({super.key, super.lazy, super.child, super.builder,
    required this.collection})
  : super(create: (context) => collection);

  final ViewModelCollector collection;

  static void rm<TViewModel extends ViewModelBase>(BuildContext context) {
    final viewModelCollection = getCollectionBy(context);
    final viewModel = viewModelCollection.getSafe<TViewModel>(orEmpty: EmptyViewModel.new);
    if (viewModel is! EmptyViewModel) {
      viewModel.dispose();
      viewModelCollection.registerViewModels({viewModel});
    }
  }

  static TViewModel of<TViewModel extends ViewModelBase>(
    BuildContext context,
    {TViewModel Function()? viewModelToInit})
  {
    final viewModelCollection = getCollectionBy(context);
    final viewModel = viewModelCollection.getSafe<TViewModel>(orEmpty: EmptyViewModel.new);
    if (viewModelToInit != null) {
      if (viewModel.isDisposed) {
        viewModelCollection.unregisterViewModel(viewModel);
      }
      if (viewModel is EmptyViewModel || viewModel.isDisposed) {
        final vm = viewModelToInit();
        viewModelCollection.registerViewModels({vm});

        return vm;
      }
    }
    return viewModel as TViewModel;
  }
}