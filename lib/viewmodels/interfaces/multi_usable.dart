import '/viewmodels/viewmodels.dart';

abstract mixin class MultiUsable {
  static Object? tryKeepDataFrom<TViewModel extends ViewModelBase>(TViewModel viewmodel) {
    return viewmodel is MultiUsable ? viewmodel.navigation.getDependencyDataFrom<TViewModel>() : null;
  }
}