import '/models/models.dart';
import '/viewmodels/viewmodels.dart';

class CustomscrollPageViewModel
  extends ViewModelBase<CustomscrollPageModel, Null, Null>
{
  CustomscrollPageViewModel() {
    incrementIndexCommand = Command((_) => performOnBusy(() async {
      await IsolateService.run(() {
        // simulate long running task
        for (var i = 0; i < 999999999; i++) {}
      });
      top.add(-top.length - 1);
      bottom.add(bottom.length);
      gridViewItemCount = gridViewItemCount > 0 ? --gridViewItemCount : 20;
    }));
    resetIndexCommand = Command((_) => Future.sync(() {
      top.clear();
      bottom.clear();
      top.add(0);
    })); 
  }
  @override get initialization => null;
  @override get modelBuilder => () => CustomscrollPageModel();
  @override get canModelBeCached => false;

  ObservableList<int> get top => model.top;
  ObservableList<int> get bottom => model.bottom;
  int get gridViewItemCount => model.gridViewItemCount;
  set gridViewItemCount (int val) => model.gridViewItemCount = val;
  String sliverList1CellText(int index) => model.sliverList1CellText(index);
  String sliverList2CellText(int index) => model.sliverList2CellText(index);
  String getGridItemIndex(int index) => model.getGridItemIndex(index);

  late final Command incrementIndexCommand;
  late final Command resetIndexCommand;
}