import '/viewmodels/viewmodels.dart';
import '/models/models.dart';

class AboutPageViewModel extends ViewModelBase<AboutPageModel, Null, Null> {
  AboutPageViewModel() {
    titlePressed = Command((_) => performOnBusy(() async => await statisticSaver.sendReaden()));
  }
  @override void Function()? get initialization => statisticSaver.stop;
  @override AboutPageModel Function() get modelBuilder => () => AboutPageModel();

  bool _changedTitleText = true;
  bool get changedTitleText => _changedTitleText;
  set changedTitleText (bool value) { _changedTitleText = value; notifyListeners(); }

  get title => changedTitleText ? model.title : model.sendButtonText;
  get message1 => model.message1;
  get message2 => model.message2;
  get message3 => model.message3;
  get sendButtText => model.sendButtonText;

  late Command titlePressed;
}