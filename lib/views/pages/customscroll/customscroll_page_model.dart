import '/models/models.dart';

class CustomscrollPageModel extends Model {
  CustomscrollPageModel() {
    _top.addListener(_onModelChanged);
    _bottom.addListener(_onModelChanged);
  }

  ObservableList<int> _top = <int>[].toObservable();
  ObservableList<int> _bottom = <int>[0].toObservable();
  int _gridViewItemCount = 20;

  ObservableList<int> get top => _top;
  set top (ObservableList<int> value) => Model.set(this, value,
    (m, v) => m._top != v ? (m._top = v) == v : false);

  ObservableList<int> get bottom => _bottom;
  set bottom (ObservableList<int> value) => Model.set(this, value,
    (m, v) => m._bottom != v ? (m._bottom = v) == v : false);

  int get gridViewItemCount => _gridViewItemCount;
  set gridViewItemCount (int value) => Model.set(this, value,
    (m, v) => m._gridViewItemCount != v ? (m._gridViewItemCount = v) == v : false);
  
  String sliverList1CellText(int index) => 'Item: ${top[index]}';
  String sliverList2CellText(int index) => 'Item: ${_bottom[index]}';
  String getGridItemIndex(int index) => 'Grid Item $index';

  void _onModelChanged() => notifyListeners();
}