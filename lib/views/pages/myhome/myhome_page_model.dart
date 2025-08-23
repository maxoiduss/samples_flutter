import '/viewmodels/viewmodels.dart';
import '/models/models.dart';

class MyHomePageModel extends Model {
  static List<Type> nestedTypes = [
    ListViewPageViewModel,
    CustomscrollPageViewModel,
    AboutPageViewModel
  ];

  int _counter = 10;
  int _selectedMenuItemIndex = 0;

  final Map<Type, String> menuItemsTypes = {
    Null : '',
    MyHomePageModel : 'GO HOME',
    ListViewPageModel : 'LIST VIEW',
    CustomscrollPageModel : 'CUST SCROLL',
    AboutPageModel : 'ABOUT APP'
  };

  late final List<String> menuItems = menuItemsTypes.values.toList();

  int get counter => _counter;
  set counter (int val) => Model.set(this, val,
    (m, v) => m._counter != v ? (m._counter = v) == v : false);

  int get selectedMenuItemIndex => _selectedMenuItemIndex;
  set selectedMenuItemIndex (int val) => Model.set(this, val,
    (m, v) => m._selectedMenuItemIndex != v ? (m._selectedMenuItemIndex = v) == v : false);
}