import 'package:flutter/material.dart';
import '/models/models.dart';
import '/views/views.dart';
import '../../widgets/widgets.dart';
export '/views/pages/customscroll/customscroll_page_viewmodel.dart';

class CustomscrollPage
  extends PageStatelessBase<CustomscrollPageViewModel>
  implements CustomscrollPageBindings
{
  static const Key centerKey = ValueKey<String>('bottom-sliver-list');

  CustomscrollPage({super.key, super.placeholder, super.title});
  /// binding set for CustomScrollPage
  @override ObservableList<int> get top => vm.top;
  @override ObservableList<int> get bottom => vm.bottom;
  @override int get gridViewItemCount => vm.gridViewItemCount;
  @override set gridViewItemCount (int v) => vm.gridViewItemCount = v;
  @override set pageIsBusy (bool v) => vm.isBusy = v;
  @override bool get pageIsBusy => vm.isBusy;
  @override String sliverList1CellText(int index) => vm.sliverList1CellText(index);
  @override String sliverList2CellText(int index) => vm.sliverList2CellText(index);
  @override String getGridItemIndex(int index) => vm.getGridItemIndex(index);
  @override void incrementIndex() => vm.incrementIndexCommand.go();
  @override void resetIndex() => vm.resetIndexCommand.go();

  @override Widget Function()? get content => _buildContent;

  Widget _buildContent() {
    final ScrollController scrollController = ScrollController();

    return DisableableWidget(
      absorbing: pageIsBusy,
      contents: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.add),
            onPressed: onPressed(() {
              incrementIndex();
              scrollController.jumpTo(-scrollController.position.extentBefore);
          })),
          title: Row(
            spacing: 16,
            children: [
            const Text("Press on the plus '+'"),
            IconButton(
              onPressed: onPressed(resetIndex),
              icon: const Icon(Icons.clear)
            ),
            IconButton(
              icon: const Icon(Icons.train),
              onPressed: onPressed(() {
                scrollController.jumpTo(scrollController.position.maxScrollExtent);
                scrollController.jumpTo(scrollController.position.maxScrollExtent);
              })
            )],
          ),
        ),
        body: CustomScrollView(
          center: centerKey,
          controller: scrollController,
          slivers: <Widget>[
            SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10.0,
                crossAxisSpacing: 10.0,
                childAspectRatio: 4.0,
                mainAxisExtent: 30.0
              ),
              delegate: SliverChildBuilderDelegate(
                (BuildContext context, int index) {
                  return Container(
                    alignment: Alignment.center,
                    color: Colors.teal[100 * (index % 9)],
                    child: Text(getGridItemIndex(index)),
                  );
                },
                childCount: gridViewItemCount,
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate((
                BuildContext context,
                int index,
              ) {
                return Container(
                  alignment: Alignment.center,
                  color: Colors.blue[200 + top[index] % 4 * 100],
                  height: 100 + top[index] % 4 * 20.0,
                  child: Text(sliverList1CellText(index)),
                );
              }, childCount: top.length),
            ),
            SliverList(
              key: centerKey,
              delegate: SliverChildBuilderDelegate((
                BuildContext context,
                int index,
              ) {
                return Container(
                  alignment: Alignment.center,
                  color: Colors.blue[200 + bottom[index] % 4 * 100],
                  height: 100 + bottom[index] % 4 * 20.0,
                  child: Text(sliverList2CellText(index)),
                );
              }, childCount: bottom.length),
            ),
          ],
        ),
      ));
  }
}
