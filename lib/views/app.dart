import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:developer' as dev;
import 'views.dart'
  show  CommonViewBase,
        ServiceProvider,
        ViewModelProvider,
        SubViewsProvider,
        WorkerProvider;
import '/viewmodels/viewmodels.dart';
import '/models/models.dart';
import '/configuration/configuration.dart';

class App extends StatelessWidget {
  const App({super.key});

  static const DependencyMVVMContainer mvvmContainer = DependencyMVVMContainer();

  static StatisticAggregator get statistics => PredefinedServices.statistics;
  static TokenService get tokens => PredefinedServices.tokens;

  @override
  Widget build(BuildContext context) {
    NavigationService.instance.container = mvvmContainer;
    CommonViewBase.getFromContainer = mvvmContainer.getViewModel;

    dev.log("App-build()");

    return MaterialApp(
      navigatorKey: NavigationService.instance.navigatorKey,
      theme: _createTheme(),
      home: MultiProvider(providers: [
        ServiceProvider(
          collection: PredefinedServices.collectionServices,
          lazy: false
        ),
        WorkerProvider(
          collection: PredefinedServices.collectionWorkers,
          lazy: false
        ),
        ViewModelProvider(
          collection: PredefinedServices.collectionViewModels,
          lazy: true
        ),
        SubViewsProvider(
          collection: PredefinedServices.collectionViews,
          lazy: true
        )
      ],
      builder: _createStartView)
    );
  }

  ThemeData _createTheme() => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
  );
  
  Widget _createStartView(BuildContext context, Widget? w) {
    HasContextManager().changeContextTo(context);
    
    return PredefinedServices
      .collectionServices
      .get<NavigationService>()
      .viewModelAsWidget<MyHomePageViewModel, Null>(
        disposeOccupiedViewModels: false
      )!;
  }
}