import '/models/models.dart';

enum Glossary {
  unchecked(value : "UncheckeD"),
  checked(value : "Checked-");

  final String value;
  const Glossary({required this.value});
}

class ListViewPageModel extends Model {
  ListViewPageModel({required this.totalCount});

  final int totalCount;
  int selectedIndex = -1;

  String pageTitle = '';

  late final List<Entity> records = List.generate(totalCount, (i) => Entity());

  void fillRecordsIconData() {
    for (var i = 0; i < records.length; ++i) {
      records[i] = Entity();
    }
    notifyListeners();
  }
  void resetSelectedIndex() => Model.set(this, -1,
    (m, v) => m.selectedIndex != v ? (m.selectedIndex = v) == v : false);
  void setSelectedIndex(int index) => Model.set(this, index,
    (m, v) => m.selectedIndex != v ? (m.selectedIndex = v) == v : false);
  void setPageTitle(String title) => Model.set(this, title,
    (m, v) => m.pageTitle != v ? (m.pageTitle = v) == v : false);
  
  String getCellTextBySelectedIndex() => selectedIndex != -1 ?
    "${Glossary.checked.value}[$selectedIndex]: $this"
    :  Glossary.unchecked.value;

  @override String toString()
   => 0 <= selectedIndex && selectedIndex < records.length ?
    "${records[selectedIndex].name} - ${records[selectedIndex].record.value}"
  : "index out of range in $runtimeType";
}
