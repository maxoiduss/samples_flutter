import '/models/models.dart';
import '/viewmodels/viewmodels.dart';

class ListViewPageViewModel 
  extends ViewModelBase<ListViewPageModel, String, int> with MultiUsable
{
  ListViewPageViewModel() {  
    fillUsersIconDataCommand = Command((_) => Future(model.fillRecordsIconData));
    resetSelectedIndexCommand = Command((_) => Future(model.resetSelectedIndex));
    setSelectedIndexCommand = Command<int>((index) => Future(() {
      model.setSelectedIndex(index ?? 0);
      saveResult(selectedIndex);
    }));
    backGestureTapCommand = Command((_) => Future(() {
      model.resetSelectedIndex();
      model.fillRecordsIconData();
    }));
  }
  @override get modelBuilder => () => ListViewPageModel(totalCount: 40);
  @override get initialization => ()
  {
    model.setPageTitle(args ?? '');
  };
  String getCellTextBySelectedIndex() => model.getCellTextBySelectedIndex();

  int get totalCount => model.totalCount;
  int get selectedIndex => model.selectedIndex;
  
  List<MapEntry<String, int>> get records => model.records;

  String get pageTitle => model.pageTitle;

  late final Command fillUsersIconDataCommand;
  late final Command resetSelectedIndexCommand;
  late final Command<int> setSelectedIndexCommand;
  late final Command backGestureTapCommand;
}