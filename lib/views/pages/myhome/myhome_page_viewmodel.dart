import '/models/models.dart';
import '../../views.dart';

class MyHomePageViewModel extends ViewModelBase<MyHomePageModel, Null, Null> {
  MyHomePageViewModel()
  {
    nestedViewModelTypes.addAll(MyHomePageModel.nestedTypes);

    openListViewPageCommand = Command((callbackFunc) => performOnBusy(() async => 
      listViewPageResult = await navigation.openViewModel<ListViewPageViewModel, String>(
        args : PageTitles.listviewPage,
        popBefore: true
      ).whenComplete(callbackFunc ?? (){})
    ));
                        
    openPageFromMenuCommand = Command((callbackFunc) => Future(() async
    {
      menuIsBusy = true;
      String errorText() => "Not provided such a Home menu item: ${menuItems[selectedMenuItemIndex]}";
      final Type chosenModel = model.menuItemsTypes.entries
        .firstWhere((pair) => pair.value == menuItems[selectedMenuItemIndex],
                    orElse: () => throw InnerException(errorText))
        .key;

      await switch (chosenModel)
      {
        Null => navigation.goBack().whenComplete(() => menuIsBusy = false),
        MyHomePageModel => Future(() {
          var result = navigation.getDependencyDataFrom<ListViewPageViewModel>();
          if (result is int) { listViewPageResult = result; }
        }).whenComplete(() => Future(goHomeAction))
          .whenComplete(notifyListeners),
        AboutPageModel => await performOnBusy(_switchToViewModel<AboutPageViewModel, Null>),
        ListViewPageModel => await performOnBusy(()
         => _switchToViewModel<ListViewPageViewModel, String>(args : PageTitles.listviewPage)),
        CustomscrollPageModel => await performOnBusy(()
         => _switchToViewModel<CustomscrollPageViewModel, Null>()),
        _ => menuIsBusy = false
      };
      callbackFunc?.call();
    }));
  }
  @override get modelBuilder => () => MyHomePageModel();  
  @override get initialization => () => Future(statisticSaver.run);
  @override get canModelBeCached => true;

  Future<Object?> _switchToViewModel<TViewModel extends ViewModelBase, TArgs>(
    { TArgs? args, bool popBefore = true }
  ) => navigation.switchToViewModel<TViewModel, MyHomePageViewModel, TArgs>(this,
                    args: args, popBefore: popBefore)
                 .whenComplete(() => menuIsBusy = false);
                 
  late void Function() goHomeAction;

  bool _menuIsBusy = false;
  bool get menuIsBusy => _menuIsBusy;
  set menuIsBusy (bool val) {
    _menuIsBusy = val;
    notifyListeners();
  }

  int get counter => model.counter;
  set counter (int val) { model.counter = val; }
  
  int get selectedMenuItemIndex => model.selectedMenuItemIndex;
  set selectedMenuItemIndex (int val) => model.selectedMenuItemIndex = val;

  int _listViewPageResult = 0;
  int get listViewPageResult => _listViewPageResult;
  set listViewPageResult (Object? val) => Model.set(this, val,
    (vm, v) => vm._listViewPageResult != v && v is int ? (vm._listViewPageResult = v) == v : false);

  List<String> get menuItems => model.menuItems;

  late final Command openListViewPageCommand;
  late final Command openPageFromMenuCommand;
}