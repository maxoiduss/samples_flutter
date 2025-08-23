import 'dart:math';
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

  String _getRandomString(int len) {
    const chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    return List.generate(len, (index) => chars[Random.secure().nextInt(chars.length)]).join();
  }

  late final List<MapEntry<String, int>> records = List.generate(totalCount, (i) => _getRandomString(5))
    .map((str) => MapEntry(str, Random.secure().nextInt(100000)))
    .toList();

  void fillRecordsIconData() {
    for (var i = 0; i < records.length; ++i) {
      records[i] = MapEntry(records[i].key, Random.secure().nextInt(100000));
    }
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

  @override String toString() => "${records[selectedIndex].key} - ${records[selectedIndex].value}";
}
