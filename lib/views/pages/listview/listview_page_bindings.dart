import '/views/pages/pages.dart';

abstract interface class ListviewPageBindings extends BindingsBase {
  int get selectedIndex;

  String get title;

  List<MapEntry<String, int>> get records;
  
  String getCellTextBySelectedIndex();
  void resetSelectedIndex();
  void setSelectedIndex(int index);
  void backGestureTap();
}