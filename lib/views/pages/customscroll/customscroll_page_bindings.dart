import '/models/models.dart';
import '/views/views.dart';

abstract interface class CustomscrollPageBindings extends BindingsBase {
  ObservableList<int> get top;
  ObservableList<int> get bottom;
  int get gridViewItemCount;
  set gridViewItemCount (int v);
  bool get pageIsBusy;
  set pageIsBusy (bool v);
  String sliverList1CellText(int index);
  String sliverList2CellText(int index);
  String getGridItemIndex(int index);
  void incrementIndex();
  void resetIndex();
}