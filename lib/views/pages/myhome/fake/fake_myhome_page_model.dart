import '/viewmodels/viewmodels.dart';
import '/models/models.dart';

class FakeMyHomePageModel extends MyHomePageModel {
  static List<Type> nestedTypes
   = MyHomePageModel.nestedTypes.take(2).toList();
  int _counter = 3;

  final Map<Type, String> menuItemsTypes = {
    Null : '',
    MyHomePageModel : 'ROK',
    ListViewPageModel : 'EMM',
    CustomscrollPageModel : 'ALL'
  };

  late final List<String> menuItems = menuItemsTypes.values.toList();

  @override int get counter => _counter;
  @override set counter (int val) => Model.set(this, val,
    (m, v) => m._counter != v ? (m._counter = v) == v : false);
}