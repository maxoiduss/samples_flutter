import '../../../models/models.dart';
import '/views/pages/pages.dart';

abstract interface class ListviewPageBindings extends BindingsBase {
  int get selectedIndex;

  String get title;

  List<Entity> get records;
  
  String getCellTextBySelectedIndex();
  void resetSelectedIndex();
  void setSelectedIndex(int index);
  void headerViewTap();
}