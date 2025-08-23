import 'package:flutter/material.dart';
import '../../../views.dart';
export 'package:samples_flutter/views/pages/listview/fake/fake_listview_page.dart';

class FakeListViewPage extends PageBase {
  const FakeListViewPage({super.key, super.title});

  @override BindingsBase createBindableViewState() => _FakeListViewPageState();
}

class _FakeListViewPageState
  extends PageStateBase<ListViewPageViewModel>
  implements ListviewPageBindings
{
  //ListViewPage({super.key, super.title});
  /// binding set for ListViewPage
  @override int get selectedIndex => vm.selectedIndex;
  @override String get title => vm.pageTitle;
  @override List<MapEntry<String, int>> get records => vm.records;
  @override String getCellTextBySelectedIndex() => vm.getCellTextBySelectedIndex();
  @override void resetSelectedIndex() => vm.resetSelectedIndexCommand.go();
  @override void setSelectedIndex(int index) => vm.setSelectedIndexCommand.go(index);
  @override void backGestureTap() => vm.backGestureTapCommand.go();
  ///
  @override Widget Function()? get content => () => _buildContent();

  Widget _buildContent() {
    ScrollController scrolling = ScrollController();

    return Scaffold(key: Key("Scaff"),
      appBar: AppBar(key: Key("pageAppBar"),
        title: Container(key: Key("appBarContainer"),
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Text(widget.title ?? title),
        ),
        backgroundColor: Colors.red,
        shadowColor: Colors.lightGreenAccent
      ),
      body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        GestureDetector(key: Key("backGesture"),
          onTap: onPressed(() {
            backGestureTap();
            scrolling.jumpTo(scrolling.position.maxScrollExtent);
          }), 
          child: Text(
            getCellTextBySelectedIndex(),
            style: TextStyle(fontSize: 26, color: const Color.fromARGB(255, 10, 10, 40))),
          ),
        Expanded(
          child: ListView.builder(
            controller: scrolling,
            itemCount: records.length,
            itemBuilder: _createListViewItem,
        ))
      ])
    );
  }
 
  Widget _createListViewItem(BuildContext context, int index) {
    final uniqCellKey = UniqueKey();
    return GestureDetector(
      onTap: onPressed(() => setSelectedIndex(index)),
      child: Container(key: uniqCellKey,
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        color: index == selectedIndex ? const Color.fromARGB(255, 253, 143, 143): Colors.white60,
        child: Row( key: uniqCellKey,
          verticalDirection: VerticalDirection.up,
          children: [
          Text("$index - ${records[index].key}", style: TextStyle(fontSize: 18, color: Colors.black87, fontWeight: FontWeight.w400)),
          TextButton.icon(onPressed: onPressed(resetSelectedIndex), label: Icon(Icons.airline_seat_flat))
          ]
        ),
      )
    );
  }
}