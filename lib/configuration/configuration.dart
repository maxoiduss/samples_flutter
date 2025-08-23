import '/views/views.dart';
import '/models/models.dart';
import 'predefined_names.dart';
import 'predefined_services.dart';

export 'predefined_names.dart';
export 'predefined_services.dart';

// ignore: non_constant_identifier_names
DependencyMVVMContainer get DC => App.mvvmContainer;
typedef PN = PredefinedNames;
typedef PS = PredefinedServices;

class Configuration
{
  void run() {
    prepareDependenices();
    prepareServices();
    prepareWorkers();
  }

  void prepareDependenices()
  {
    DC.registerViewAndViewModel(() => AboutPage(), () => AboutPageViewModel());
    DC.registerViewAndViewModel(() => MyHomePage(title: PageTitles.myhomePage),
                                () => MyHomePageViewModel());
    DC.registerViewAndViewModel(() => ListViewPage(),
                                () => ListViewPageViewModel());
    DC.registerViewAndViewModel(() => CustomscrollPage(placeholder: GifLoader(name: PN.load)),
                                () => CustomscrollPageViewModel());
  }

  void prepareServices() {
    PS.collectionServices.registerServices(
    {
      NavigationService.instance,
      ModelCacheContainer(preCache: [/* to use precache model should be cachable */])
    });
  }
  
  void prepareWorkers() {
    PS.collectionWorkers.registerWorkers(
    {
      StatisticWorker(callPeriodInSeconds: 10,
        allViewModelsType: DependencyMVVMContainer.getAllViewModelTypes
      )
    });
  }
}