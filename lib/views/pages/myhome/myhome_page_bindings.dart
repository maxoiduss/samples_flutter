import '/views/views.dart';

abstract interface class MyHomePageBindings
  extends BindingsBase
{
  bool get menuIsBusy;
  set menuIsBusy (bool value);

  int get counter;
  set counter (int v);

  int get selectedMenuItemIndex;
  set selectedMenuItemIndex (int v);

  int get openPageResult;

  List get menuItems;

  void openPageFromMenu();
  void openListViewPage();
  void setGoHomeAction();
}