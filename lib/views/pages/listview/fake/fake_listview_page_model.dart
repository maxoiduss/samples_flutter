import '../../../views.dart';
import '../listview_page_model.dart' show ListViewPageModel;
import '/models/models.dart';

enum Glossary {
  unchecked(value : "UncheckeD"),
  checked(value : "Checked-");

  final String value;
  const Glossary({required this.value});
}

class FakeListViewPageModel extends ListViewPageModel {
  FakeListViewPageModel() : super(totalCount: 20);

  int selectedIndex = -1;

  @override String pageTitle = '';

  @override void resetSelectedIndex() => Model.set(this, -1,
    (m, v) => m.selectedIndex != v ? (m.selectedIndex = v) == v : false);
  @override void setSelectedIndex(int index) => Model.set(this, 10,
    (m, v) => m.selectedIndex != v ? (m.selectedIndex = v) == v : false);
  @override void setPageTitle(String title) => Model.set(this, title + ' fake!',
    (m, v) => m.pageTitle != v ? (m.pageTitle = v) == v : false);
  
  @override String getCellTextBySelectedIndex() => selectedIndex != -1 ?
    "${Glossary.checked.value}[$selectedIndex]: $this"
    :  Glossary.unchecked.value;
}
